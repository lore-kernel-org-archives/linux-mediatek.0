Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3ED4606A682
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jArEmAp/;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IZofaWTc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xW1OWKypJRTIHYLjW6EWulGDVfpJi32YNuTHpB+v4ac=; b=jArEmAp/z18WuOd3vadkNu8had
	Aem97I4GHzZeL3FRnaUvT9N4Ioauw89Aw+odB2HOE96B/7sYgTjP5Crjc7WzYkkNKhdkHWffGWO9t
	vPTOVUzbtn/LazxlICJyRtcVzD2ij1N/ilbmabvAUNd+a+R//vwNDfEPbVWeFYy/1vLFstYiYeb8I
	+to9e3/kPUk6dhq5/QxuCpt4NBxY9YErqciW8pbYTUNcPM5zuRLOq1+MR3YFlQrBNTjv5haw16GHq
	ktXz4NKM7of1gZx2Tz39x8Z4AO7JRjoZnS5+gsolD5ot3pY4iYW+WymXqfbsg9ZOn+p5mNCCCWjCJ
	NZ9br8Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDlI-0000000614Z-3otR;
	Sun, 20 Dec 2026 10:03:28 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDjd-00000005za5-23ge;
	Sun, 20 Dec 2026 10:01:58 +0000
X-UUID: 564e80d4fc5c11f1a36277631523a8d6-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=xW1OWKypJRTIHYLjW6EWulGDVfpJi32YNuTHpB+v4ac=;
	b=IZofaWTcUCLh67dJDD5tvYMZRpXvIoMLK1wOIOCbHQ3/cZwJ0t15zlykvEMtAZKJU7WknIonkyiqlG4T8SSf485UmuBhQ0s5J77MO9GMuoAYkBz4vSaGKgkDWtIF76lUMJmuMverSnhEh/CEvpGiktnXo+9KInrVIMRjoGbBp+Y=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:e1771aa4-6978-433b-891e-55528eac271d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:21e09e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 564e80d4fc5c11f1a36277631523a8d6-20261220
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1213337493; Sun, 20 Dec 2026 03:01:34 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:31 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:29 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen
	<andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>, Houlong Wei
	<houlong.wei@mediatek.com>, Nathan Chancellor <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Kyrie Wu <kyrie.wu@mediatek.com>, "Hans
 Verkuil" <hverkuil+cisco@kernel.org>, Sebastian Fricke
	<sebastian.fricke@collabora.com>, Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>, Haoxiang Li
	<lihaoxiang@isrc.iscas.ac.cn>, Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Alexandre Courbot
	<acourbot@chromium.org>, Xiaoyong Lu <xiaoyong.lu@mediatek.com>, George Sun
	<george.sun@mediatek.com>, <linux-remoteproc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-media@vger.kernel.org>,
	<llvm@lists.linux.dev>
Subject: [PATCH 34/34] media: mediatek: vcodec: pin decoder state across media requests
Date: Sun, 20 Dec 2026 18:00:28 +0800
Message-ID: <20261220100028.2627682-35-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020145_606468_6D4F5B64 
X-CRM114-Status: GOOD (  20.28  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Retain a V4L2 device reference in each decoder media request and release it
only when the request is freed. Reject allocation and validation after
decoder shutdown while preserving the existing manual request completion
refcount and queue serialization.

Keep a separate V4L2 reference for the registered media devnode until its
final release, so an open media file keeps the embedded media state and
locks alive after unregister. Preserve the media core's devnode driver data
and derive the decoder from it in the release callback.

Retain the video device containing the mem2mem source entity until
media-controller teardown finishes. Otherwise unregistering a video node
without open files can free the source entity before media cleanup.

Serialize video and media registration, entity references and release
callback publication with shutdown. Module ownership remains managed by
media core independently of these device-memory references.
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/mtk_vcodec_dec_drv.c       | 39 ++++++++++++++-----
 .../vcodec/decoder/mtk_vcodec_dec_drv.h       |  4 ++
 .../vcodec/decoder/mtk_vcodec_dec_stateless.c | 21 +++++++++-
 3 files changed, 52 insertions(+), 12 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
index 2d8752b7e81d..056ef9377687 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
@@ -351,6 +351,15 @@ static void mtk_vcodec_dec_get_chip_model(struct mtk_vcodec_dec_dev *vdec_dev)
 	vdec_dev->chip_model = vdec_dev->vdec_pdata->chip_model;
 }
 
+static void mtk_vcodec_dec_media_release(struct media_devnode *node)
+{
+	struct media_device *mdev = dev_get_drvdata(&node->dev);
+	struct mtk_vcodec_dec_dev *dev =
+		container_of(mdev, struct mtk_vcodec_dec_dev, mdev_dec);
+
+	v4l2_device_put(&dev->v4l2_dev);
+}
+
 static void mtk_vcodec_dec_video_release(struct video_device *vfd)
 {
 	struct mtk_vcodec_dec_dev *dev = video_get_drvdata(vfd);
@@ -451,6 +460,8 @@ static void mtk_vcodec_dec_unregister(struct mtk_vcodec_dec_dev *dev)
 	if (dev->media_controller_registered) {
 		v4l2_m2m_unregister_media_controller(dev->m2m_dev_dec);
 		dev->media_controller_registered = false;
+		put_device(&dev->media_vfd->dev);
+		dev->media_vfd = NULL;
 	}
 	if (dev->dbgfs_initialized) {
 		mtk_vcodec_dbgfs_deinit(&dev->dbgfs);
@@ -583,32 +594,40 @@ static int mtk_vcodec_probe(struct platform_device *pdev)
 		v4l2_disable_ioctl(vfd_dec, VIDIOC_TRY_DECODER_CMD);
 	}
 
+	mutex_lock(&dev->dev_mutex);
+	if (dev->removed) {
+		ret = -ENODEV;
+		goto err_unlock;
+	}
 	ret = video_register_device(vfd_dec, VFL_TYPE_VIDEO, -1);
 	if (ret)
-		goto err_unregister;
+		goto err_unlock;
 	dev->video_registered = true;
 	if (dev->media_initialized) {
 		ret = v4l2_m2m_register_media_controller(dev->m2m_dev_dec, vfd_dec,
 							 MEDIA_ENT_F_PROC_VIDEO_DECODER);
 		if (ret)
-			goto err_unregister;
+			goto err_unlock;
+		/* The mem2mem source entity is embedded in the video device. */
+		get_device(&vfd_dec->dev);
+		dev->media_vfd = vfd_dec;
 		dev->media_controller_registered = true;
+		v4l2_device_get(&dev->v4l2_dev);
 		ret = media_device_register(&dev->mdev_dec);
-		if (ret)
-			goto err_unregister;
+		if (ret) {
+			v4l2_device_put(&dev->v4l2_dev);
+			goto err_unlock;
+		}
+		dev->mdev_dec.devnode->release = mtk_vcodec_dec_media_release;
 	}
 	mtk_vcodec_dbgfs_init(dev, false);
 	dev->dbgfs_initialized = true;
-	mutex_lock(&dev->dev_mutex);
-	if (dev->removed) {
-		mutex_unlock(&dev->dev_mutex);
-		ret = -ENODEV;
-		goto err_unregister;
-	}
 	WRITE_ONCE(dev->ready, true);
 	mutex_unlock(&dev->dev_mutex);
 	return 0;
 
+err_unlock:
+	mutex_unlock(&dev->dev_mutex);
 err_unregister:
 	mtk_vcodec_dec_unregister(dev);
 	return ret;
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
index 1dd498efda85..2e6bdee8a724 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
@@ -149,10 +149,12 @@ struct mtk_vcodec_dec_pdata {
  * struct mtk_vcodec_dec_request - Media request private data.
  * @refcount: Used to ensure we don't complete the request too soon
  * @req: Media Request structure
+ * @dev: Decoder state retained until the media request is freed
  */
 struct mtk_vcodec_dec_request {
 	struct kref refcount;
 	struct media_request req;
+	struct mtk_vcodec_dec_dev *dev;
 };
 
 /**
@@ -255,6 +257,7 @@ struct mtk_vcodec_dec_ctx {
  * @v4l2_dev: V4L2 device to register video devices for.
  * @vfd_dec: Video device for decoder
  * @mdev_dec: Media device for decoder
+ * @media_vfd: Video reference keeping the mem2mem source entity alive
  *
  * @m2m_dev_dec: m2m device for decoder
  * @plat_dev: platform device
@@ -304,6 +307,7 @@ struct mtk_vcodec_dec_dev {
 	struct v4l2_device v4l2_dev;
 	struct video_device *vfd_dec;
 	struct media_device mdev_dec;
+	struct video_device *media_vfd;
 
 	struct v4l2_m2m_dev *m2m_dev_dec;
 	struct platform_device *plat_dev;
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
index da205fc8d338..5533dfff70c1 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
@@ -698,24 +698,41 @@ static int mtk_vcodec_dec_ctrls_setup(struct mtk_vcodec_dec_ctx *ctx)
 
 static struct media_request *fops_media_request_alloc(struct media_device *mdev)
 {
+	struct mtk_vcodec_dec_dev *dev =
+		container_of(mdev, struct mtk_vcodec_dec_dev, mdev_dec);
 	struct mtk_vcodec_dec_request *req;
 
+	mutex_lock(&dev->dev_mutex);
+	if (!dev->ready || dev->removed) {
+		mutex_unlock(&dev->dev_mutex);
+		return NULL;
+	}
 	req = kzalloc_obj(*req);
-
-	return &req->req;
+	if (req) {
+		req->dev = dev;
+		v4l2_device_get(&dev->v4l2_dev);
+	}
+	mutex_unlock(&dev->dev_mutex);
+	return req ? &req->req : NULL;
 }
 
 static void fops_media_request_free(struct media_request *mreq)
 {
 	struct mtk_vcodec_dec_request *req = req_to_dec_req(mreq);
+	struct mtk_vcodec_dec_dev *dev = req->dev;
 
 	kfree(req);
+	v4l2_device_put(&dev->v4l2_dev);
 }
 
 static int fops_media_request_validate(struct media_request *mreq)
 {
+	struct mtk_vcodec_dec_dev *dev = req_to_dec_req(mreq)->dev;
 	const unsigned int buffer_cnt = vb2_request_buffer_cnt(mreq);
 
+	if (!READ_ONCE(dev->ready) || READ_ONCE(dev->removed))
+		return -ENODEV;
+
 	switch (buffer_cnt) {
 	case 1:
 		/* We expect exactly one buffer with the request */

