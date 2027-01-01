Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA89606A683
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 17:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OkHmNxTh;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=w8k3OeCX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aJN1TRKYhUTLQ6+AmPt2I40+TgdLbllShfQBvILqkeM=; b=OkHmNxThF5k8jc+r7M4C0Dbv6z
	Thb2LW14rZeD01+ZtyKfLUqQBqkafh06UAsctsyNL9MQzpkO6XFyt25MOFEZuK9P2FYvT8pQgTNEz
	Gjf+XiqQZuVbrRU2UL4Bi6Znpy7g7KQMVVxn2Vwipa+pUJ2OMafp/dke2DxB/ha+NMvnepL2n6AR4
	jRRMKbY1GNuL+EszcuET5b4lAF1CIrvNICCHJc4h9urVj/lRUTxNK0/rY1YoYElAE424Nz+V4e8br
	n7jpYxSOHT4rOS52bjwlkSVIEz7mT0fSN8Z/9SSsPVUcPYATLuO6jybiESGwi0K3lqkA3bLcHQ9Yr
	L95hAJQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgtW-00000001lXK-2Kp4;
	Fri, 01 Jan 2027 17:58:26 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgtJ-00000001lUf-34Yb;
	Fri, 01 Jan 2027 17:58:25 +0000
Received: from 192.168.0.102 (unknown [183.34.200.217])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f6d09b4;
	Sat, 2 Jan 2027 01:58:02 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Yunfei Dong <yunfei.dong@mediatek.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>
Cc: Lewis Lakerink <lewis@retsim.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Kyrie Wu <kyrie.wu@mediatek.com>,
	Irui Wang <irui.wang@mediatek.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2 0/2] media: mediatek: vcodec: harden IPI instance validation and lifetime
Date: Sat,  2 Jan 2027 01:58:00 +0800
Message-ID: <20270101175802.59107-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2d266cf2703a1kunmd4854064129331
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSENJVh8fGB0dQk5NGh1JT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKQ0hVSE9VSUtLVUlKTFlXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=w8k3OeCXLEgrQQtnAmSxTpAgDkvvGZmJjJDGiQ1+A5BRvLPQcya2W3W/VanlU+z4xGsAafTTc43pQLk7cp/7I0u38a5rJa2SjlzXS7W4MyY7ykL8HLvnY3ymXj7qZ85hNNiCqpH7Y3WasTQX3yuceTvL0Hf2rFLg8s8kfMmjJU4=; c=relaxed/relaxed; s=default; d=mail2.sysu.edu.cn; v=1;
	bh=aJN1TRKYhUTLQ6+AmPt2I40+TgdLbllShfQBvILqkeM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_095817_874213_F386ACE2 
X-CRM114-Status: UNSURE (   9.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series fixes unvalidated vpu pointer dereferences and
teardown lifetime races in the MediaTek vcodec decoder and encoder IPI
handlers:

1. vpu_dec_ipi_handler() and vpu_enc_ipi_handler() read the instance
   pointer before validating priv, data, or the IPI message length,
   dereference vpu->ctx before or after a failed instance lookup, and
   write vpu->failure / vpu->signaled through the invalid pointer.
   As Lewis Lakerink observed on an MT8196 Chromebook, this does not
   require corrupted firmware: a late VPU_IPIMSG_ENC_DEINIT_DONE ACK
   arriving after killing ffmpeg while encoding is enough to trigger
   a NULL pointer dereference in vpu_enc_ipi_handler().

2. As Yaohan Li pointed out in review of v1 (and Lewis Lakerink noted
   remains in a simple early-return fix), two teardown lifetime windows
   also exist: ctx->vpu_inst is published early in vpu_{dec,enc}_init()
   and never cleared on init error paths or in vpu_{dec,enc}_deinit(),
   and vpu_{dec,enc}_check_ap_inst() drops dev->dev_ctx_lock before
   returning, leaving a TOCTOU UAF window against concurrent teardown.

Both patches apply directly on top of current mainline / linux-next with
no prerequisites and are intended for stable backporting across both
decoder and encoder. (Note: Kyrie Wu's stateless decoder hardening series
also addresses the decoder side on top of the MT8196/MT8189 enablement
prerequisites; this standalone series fixes both decoder and encoder on
mainline and stable trees.)

Changes in v2:
- Document that a late ACK after teardown (e.g., killing ffmpeg while
  encoding on MT8196) is sufficient to trigger the crash without
  corrupted firmware (Lewis Lakerink).
- Hold dev->dev_ctx_lock via guard(spinlock_irqsave) across
  vpu_{dec,enc}_check_ap_inst() and the full IPI handler body, and
  publish/clear ctx->vpu_inst under dev->dev_ctx_lock on init, init
  error paths, and deinit (Yaohan Li).
- Add ABI-aware offsetofend() per-msg_id payload length checks
  (preserving legacy MT8173 VPU and SCP ABI v1/v2 layouts) and use
  ratelimited error logging for malformed/unknown-instance IPIs without
  printing raw untrusted pointers (Yaohan Li).
- Link to v1: https://lore.kernel.org/linux-media/20261209192802.65789-1-hujt25@mail2.sysu.edu.cn/

Compile-tested with W=1 on ARCH=arm64 (full drivers/media/platform/
mediatek/vcodec/ with default config and with CONFIG_PROVE_LOCKING=y +
VPU/SCP enabled) and ARCH=arm (CONFIG_PROVE_LOCKING=y), and checked with
checkpatch.pl --strict --max-line-length=80.

Juntao Hu (2):
  media: mediatek: vcodec: decoder: harden IPI instance validation and
    lifetime
  media: mediatek: vcodec: encoder: harden IPI instance validation and
    lifetime

 .../mediatek/vcodec/decoder/vdec_vpu_if.c     | 147 +++++++++++++-----
 .../mediatek/vcodec/encoder/venc_vpu_if.c     | 127 ++++++++++-----
 2 files changed, 200 insertions(+), 74 deletions(-)

-- 
2.34.1

