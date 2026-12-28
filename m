Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD609606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 20:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pCK5XfmV;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=YpWqy66+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=q9qyEH6xtmyAfRC8u8tqpSC18ERH6yJy9r86OtaAipc=; b=pCK5XfmVIvxe71ee4ZskUK+lVE
	kp/HBIuqDUGSmxes6zQXcndJbg+2t6uUZoMY8Y4lDoYIjKbDqzPXg6ERxpE94rW9XGpGh8bvY4bxQ
	AyF5n1b2CsBxHr5Zn8WiSeuwznuIxGKBmrVpp5B2w80g8X0qrzofgPA1qDJYsv4N89gAsX/Wob0mD
	U/pE1B1awbos6tuce/ftovktUUPb+qwDW1N+kHNTDZbfU5JIkc+wv+3XI9utl0n4s2phvteO9I4ej
	OyukXkmMdZV7RSK5Y4GZxb2TBKhXaS1T4BLOrR4h+guhBKCpVPWLQTQYd5378jmBOyUIblZeVXcKK
	ML9I7+lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHlS-00000002rlf-1jD1;
	Mon, 28 Dec 2026 20:56:18 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHlQ-00000002rl2-2AHm;
	Mon, 28 Dec 2026 20:56:17 +0000
Received: from abreu (ip-095-090-242-213.vkd79.pools.vodafone-ip.de [95.90.242.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 1F8F24C2C90B5E;
	Mon, 28 Dec 2026 21:55:59 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH 1/2] media: mediatek: vcodec: Use separate debugfs directory for VP8 encoder
Date: Mon, 28 Dec 2026 21:55:26 +0100
Message-ID: <20261228205527.445612-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798491360; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=q9qyEH6xtmyAfRC8u8tqpSC18ERH6yJy9r86OtaAipc=; 
	b=YpWqy66+hxCVgrku/8pvwQhDUQnC/fIlUYKGV4j1bSsTUCzvrW4hUOxgMmteymIrCNBaV97PDCgP
	KTMOuIlBmriIc0IZ5l383TmpfgKDn1gjO0M0VvfGm9Uipy+h/m/4Zcm+PQ7PiiiMKIOQMnwNmjZM2I
	3bqeRJRVp2Mn+NvU5bhzqhFaSrdaRUv7saxNcD251ZJQSJh0kE1HptaXf+KkSUX1qRKOZDvNZsvhDc
	ymIoThANZRSTnw1/vqF7JAQVlb9I8fOCuqjWbwwUZVCwC6QzamAsqSygNUYSWHMW6vuDZcQOb3jWQh
	MsgyzypXHQlMsxRiNlZCq6BQYSbz/e0Q==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_125616_728035_34C36367 
X-CRM114-Status: GOOD (  11.71  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MT8173 has two encoder devices, one for H.264 and one for VP8. Both
create the debugfs directory `vcodec-enc`, so the second one fails. On
the Acer Chromebook R13 (elm) Linux logs:

    debugfs: Directory 'vcodec-enc' with parent '/' already present!
    mtk-vcodec-enc 19002000.vcodec: create venc dir err:1

The encoder itself is not affected, and the two files in the directory
control module-wide variables.

Name the directory of the VP8 encoder `vcodec-enc-vp8`, like in its
compatible string. The path for all other encoders stays the same.

Boot-tested on the Acer Chromebook R13 (elm) as backport on Linux
6.12.123: the messages are gone, and both encoders are registered.

Fixes: 5910584b560b ("media: mediatek: vcodec: Change dbgfs interface to support encode")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Written with Claude Code, claude-opus-5-6.
    
    Encoding was not tested, and the error path of patch 2/2 was not
    triggered. On this base only compile-tested (arm64 defconfig, clang,
    W=1).
    
 .../platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c     | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
index 8528534e41ef4..8afefe87a06cc 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
@@ -202,8 +202,13 @@ static void mtk_vcodec_dbgfs_vdec_init(struct mtk_vcodec_dec_dev *vcodec_dev)
 static void mtk_vcodec_dbgfs_venc_init(struct mtk_vcodec_enc_dev *vcodec_dev)
 {
 	struct dentry *vcodec_root;
+	const char *name = "vcodec-enc";
 
-	vcodec_dev->dbgfs.vcodec_root = debugfs_create_dir("vcodec-enc", NULL);
+	/* MT8173 has a second encoder device, which only supports VP8 */
+	if (vcodec_dev->venc_pdata->core_id == VENC_LT_SYS)
+		name = "vcodec-enc-vp8";
+
+	vcodec_dev->dbgfs.vcodec_root = debugfs_create_dir(name, NULL);
 	if (IS_ERR(vcodec_dev->dbgfs.vcodec_root))
 		dev_err(&vcodec_dev->plat_dev->dev, "create venc dir err:%d\n",
 			IS_ERR(vcodec_dev->dbgfs.vcodec_root));
-- 
2.56.1


