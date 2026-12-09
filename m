Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BEA606A325
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K49qG124;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=NzAhxLa/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NZ4nyAsw3SFzUEz+5Lkw9gkOQyu0yCm9Ivs9qc2j/5A=; b=K49qG124tfkexSD2D5OyZTmKR/
	a2ptfS/gFEsujstIHGjDVOpbVUs0jUdyoO10mmdzuavgrtnXY+rOUs+Mv6DeKqqBuVatfzkw/Ozed
	etuWoZG8qBKSqKSl/hXg6jKSooA03I6Pv7E6zNYkKNEXGj42bWY4NHa18uwW/ZSKwvDdL8nH9fTO1
	zmRpVmCsk5pcF0XIceT0AuqEeF2SDx3VBjymfbPwsofTWLcam18GbLf7IghQnl6odXcLef8GvTv7z
	el32BBquRPcezZpHDyNNte/c0MOw9S/D7jkWHianGpvGelw+EZgKhb2n0xHs11RU2RvD3q9yC0ca7
	UoggwE+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPY-0000000D9fc-3xW3;
	Wed, 09 Dec 2026 19:33:08 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPV-0000000D9az-2gls
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 19:33:07 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b6a2a;
	Thu, 10 Dec 2026 03:28:02 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/2] media: mediatek: vcodec: avoid dereferencing unvalidated vpu pointers in IPI handlers
Date: Thu, 10 Dec 2026 03:28:00 +0800
Message-ID: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25c46ef6b03a1kunm065d1e185aa58
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUhDVh0aTElJGUpOGhkYQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=NzAhxLa/Uco+wvIwBLXZ+TxMulLM9d2FXcpdsQ5BgOvHXwFvQZy35GvKaboLuBWF3WEuyKbQn1a8sXjXB8/RxZqySj1UvJDAcobev4JkPQu4EFH0JWyh+tTYrTCNHuec3eNXI05DeqYZ9chN+vAyuSrPMHG9E621/LH7BfDsMy0=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=NZ4nyAsw3SFzUEz+5Lkw9gkOQyu0yCm9Ivs9qc2j/5A=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113305_896216_A8D8FF8B 
X-CRM114-Status: UNSURE (   3.76  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series fixes incomplete firmware-supplied pointer validation
in the MediaTek vcodec decoder and encoder IPI handlers:

1. vpu_dec_ipi_handler() calls vpu_dec_check_ap_inst(), but on lookup
   failure its combined error branch still dereferences vpu->ctx and
   writes vpu->failure and vpu->signaled.
2. vpu_enc_ipi_handler() dereferences vpu->ctx in mtk_venc_debug() before
   calling vpu_enc_check_ap_inst(), and similarly dereferences and writes
   through vpu on lookup failure.

Both patches validate incoming IPI lengths and return immediately via
mtk_v4l2_err(dev->plat_dev, ...) without dereferencing vpu when the
instance lookup fails. Both are compile-tested with ARCH=arm64 W=1 and
verified with checkpatch.pl --strict.

Juntao Hu (2):
  media: mediatek: vcodec: decoder: avoid dereferencing invalid vpu in
    IPI handler
  media: mediatek: vcodec: encoder: avoid dereferencing invalid vpu in
    IPI handler

 .../mediatek/vcodec/decoder/vdec_vpu_if.c       | 17 ++++++++++++++---
 .../mediatek/vcodec/encoder/venc_vpu_if.c       | 17 ++++++++++++++---
 2 files changed, 28 insertions(+), 6 deletions(-)

-- 
2.34.1


