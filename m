Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264DC606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 20:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OskowpyG;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=F8FW479S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BBHBz9i1X/snyRAeUsLoPa5xawvUh/UZRnUondkVDvs=; b=OskowpyGiSo7pV
	gDjYSuwHB+4dtUJN9vA7YVRVIZ7+EqlQuwFJoSdEsH2trTAb/BEkYdnzEJLhiwDPtAY7fVoWBVzpA
	l6kO/HFxt8l9d49aQvHM02ONSaWqXpl8y7IxUFSx4TLplFl0JZThxNSe3JcF7EDBY8Al1jlcJZokj
	xY/JP6DkU9HU900thlnX8qnIyNcMiZoStbFiPFoSvn5WUb+QOt34vlAuYIO/10fEwfmpCteHAG7wK
	Mf6/jaC8pQjx7DdJbl/Q2jSLB2tpR+SIHqDrrZs6yUttSw17zs0P5b7vljRrQ8RmzesM7fRmySOTo
	MDtZ8Ny/FyAZC0Px3OLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHm0-00000002rql-3avP;
	Mon, 28 Dec 2026 20:56:52 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHly-00000002rpu-1XW0;
	Mon, 28 Dec 2026 20:56:52 +0000
Received: from abreu (ip-095-090-242-213.vkd79.pools.vodafone-ip.de [95.90.242.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id ED75F4C2F3FFB0;
	Mon, 28 Dec 2026 21:56:09 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: mediatek: vcodec: Print error code if encoder debugfs setup fails
Date: Mon, 28 Dec 2026 21:55:28 +0100
Message-ID: <20261228205527.445612-4-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228205527.445612-2-pmenzel@molgen.mpg.de>
References: <20261228205527.445612-2-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798491370; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=BBHBz9i1X/snyRAeUsLoPa5xawvUh/UZRnUondkVDvs=; 
	b=F8FW479S/grUkWPZ0mki2WeRXeWoHalnshVREI2Qvb1oXSXQ+e5M5EQruGIBeaPYNDkADhZJ5Ke4
	frIQ2XNR0BXMoBlCIGlwoE0BFb2T8CgJ/jmE4Xx7uNUGvE0RaNWzaWkr1BfbbuwIq0BHbq3oaBNAcN
	iW0zysSAbtSi9NwLwZth2/0foDuCeTlqSOm1ZnmM+4C2bgEfGeHOakWztj5muiXsP1dQttfyj0dWIS
	WelJQPsocmaWvdPfrsZ0+uYdbZXsH67ACsgktzz7GAn/D+7pDEr8cBQa1NHDJc8xDEGBTZTMtrQLyN
	vylSKwgBUmFChQgr/z0AUSoDbKKZ3dyg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_125650_562205_43E2ECED 
X-CRM114-Status: UNSURE (   9.07  )
X-CRM114-Notice: Please train this message.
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

The message prints the result of IS_ERR(), which is always 1 there:

    mtk-vcodec-enc 19002000.vcodec: create venc dir err:1

Print the error itself with %pe, as the decoder already does.

Boot-tested on the Acer Chromebook R13 (elm) as backport on Linux 6.12.123.

Fixes: 5910584b560b ("media: mediatek: vcodec: Change dbgfs interface to support encode")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Written with Claude Code, claude-opus-5-6.
    
 .../media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
index 8afefe87a06cc..452c9e6906bc1 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
@@ -210,8 +210,8 @@ static void mtk_vcodec_dbgfs_venc_init(struct mtk_vcodec_enc_dev *vcodec_dev)
 
 	vcodec_dev->dbgfs.vcodec_root = debugfs_create_dir(name, NULL);
 	if (IS_ERR(vcodec_dev->dbgfs.vcodec_root))
-		dev_err(&vcodec_dev->plat_dev->dev, "create venc dir err:%d\n",
-			IS_ERR(vcodec_dev->dbgfs.vcodec_root));
+		dev_err(&vcodec_dev->plat_dev->dev, "create venc dir err:%pe\n",
+			vcodec_dev->dbgfs.vcodec_root);
 
 	vcodec_root = vcodec_dev->dbgfs.vcodec_root;
 	debugfs_create_x32("mtk_v4l2_dbg_level", 0644, vcodec_root, &mtk_v4l2_dbg_level);
-- 
2.56.1


