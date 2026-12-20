Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C17E606A32F
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=piDzWENX;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=FVPlyO9d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ilBahgHxjTBwfNyRQGBaItIlM8GiFrj1JCd9sowXSOg=; b=piDzWENXd/5TkedTJM7ctj4bDk
	V4DY7P2AfSELuMaEMLtDxvOfRkpdNLc6yW/1e4tarw1VNjWs+F9/hDiKo6Lsnw47p8b8nE12qBOAD
	mQPV3/HAy96rshVXdZ9lxYxsI9hE/R2w1ZaCehI9pWyAXych0kuB8fDO3JICnJLtWyCPaEPCEVJO1
	zNRgAHhzgxJdLMiL74pUdsGNM2CeMX3tm/hNFSlyM0fINPkWkkY5MvkZ4gjtFx4kwG20aguW/qIdz
	FBZj0uAZCsWufs19Dr9fyQLz7tjxdUEByrYq+KQDrx2ct6Fa46WNyAUSp6X+srYjWI9k/aESRlS6i
	jYaWRmqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDlF-000000060xn-3NxK;
	Sun, 20 Dec 2026 10:03:25 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDjN-00000005zKM-25VK;
	Sun, 20 Dec 2026 10:01:37 +0000
X-UUID: 524c0646fc5c11f1a170bf5142e12a73-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=ilBahgHxjTBwfNyRQGBaItIlM8GiFrj1JCd9sowXSOg=;
	b=FVPlyO9dhwvypoMxPiHbdRNp7h9jwuC1hRgRtD4BFSBYUYJ0ZTfhmdr2NdJUXWvy3dQIFxDJ272otgHFx0BnCjhbooEurCySA90IZ5zqOfs0FiBvu5mKouaIc5v0pfFH7NmdQi7GYk9U6sgmk7OZq+JTPKwf+ELOaYBMyxLMCV0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8528f073-33d8-461a-bc71-abcfa530586b,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:46f1aa54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 524c0646fc5c11f1a170bf5142e12a73-20261220
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1077694960; Sun, 20 Dec 2026 03:01:27 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:24 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:22 +0800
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
Subject: [PATCH 30/34] media: mc: pin the request callback owner until release returns
Date: Sun, 20 Dec 2026 18:00:24 +0800
Message-ID: <20261220100028.2627682-31-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020129_626730_B9DA0E31 
X-CRM114-Status: GOOD (  18.31  )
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

Media requests can outlive their media file and devnode registration. Pin
the module owning the media devnode before entering a custom request
allocator and retain that reference until the final request free callback
returns.

Snapshot the owner under graph_mutex, reject an unregistered device or
unloading module, and balance the reference on allocation and file
descriptor failures. Save the owner locally before req_free can release the
request memory.

Detach the media devnode under graph_mutex before unregistering it.
Request allocation snapshots and pins the callback owner under the same
lock, so it cannot look up the node while teardown releases it.

Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 drivers/media/mc/mc-device.c  |  9 ++++++---
 drivers/media/mc/mc-request.c | 20 +++++++++++++++++++-
 include/media/media-request.h |  2 ++
 3 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/media/mc/mc-device.c b/drivers/media/mc/mc-device.c
index f8ea7cfe10b2..b3234e4226d3 100644
--- a/drivers/media/mc/mc-device.c
+++ b/drivers/media/mc/mc-device.c
@@ -810,6 +810,7 @@ EXPORT_SYMBOL_GPL(media_device_unregister_entity_notify);
 
 void media_device_unregister(struct media_device *mdev)
 {
+	struct media_devnode *devnode;
 	struct media_entity *entity;
 	struct media_entity *next;
 	struct media_interface *intf, *tmp_intf;
@@ -849,15 +850,17 @@ void media_device_unregister(struct media_device *mdev)
 		media_gobj_destroy(&intf->graph_obj);
 	}
 
+	/* Stop request allocators from finding the node before releasing it. */
+	devnode = mdev->devnode;
+	mdev->devnode = NULL;
 	mutex_unlock(&mdev->graph_mutex);
 
 	dev_dbg(mdev->dev, "Media device unregistered\n");
 
 	debugfs_remove_recursive(mdev->media_dir);
-	device_remove_file(&mdev->devnode->dev, &dev_attr_model);
-	media_devnode_unregister(mdev->devnode);
+	device_remove_file(&devnode->dev, &dev_attr_model);
+	media_devnode_unregister(devnode);
 	/* devnode free is handled in media_devnode_*() */
-	mdev->devnode = NULL;
 }
 EXPORT_SYMBOL_GPL(media_device_unregister);
 
diff --git a/drivers/media/mc/mc-request.c b/drivers/media/mc/mc-request.c
index e1387f039780..6de613b8cfdd 100644
--- a/drivers/media/mc/mc-request.c
+++ b/drivers/media/mc/mc-request.c
@@ -13,8 +13,10 @@
 #include <linux/anon_inodes.h>
 #include <linux/file.h>
 #include <linux/refcount.h>
+#include <linux/module.h>
 
 #include <media/media-device.h>
+#include <media/media-devnode.h>
 #include <media/media-request.h>
 
 static const char * const request_state[] = {
@@ -63,6 +65,7 @@ static void media_request_release(struct kref *kref)
 	struct media_request *req =
 		container_of(kref, struct media_request, kref);
 	struct media_device *mdev = req->mdev;
+	struct module *owner = req->owner;
 
 	dev_dbg(mdev->dev, "request: release %s\n", req->debug_str);
 
@@ -76,6 +79,7 @@ static void media_request_release(struct kref *kref)
 	else
 		kfree(req);
 	atomic_dec(&mdev->num_requests);
+	module_put(owner);
 }
 
 void media_request_put(struct media_request *req)
@@ -289,19 +293,32 @@ EXPORT_SYMBOL_GPL(media_request_get_by_fd);
 int media_request_alloc(struct media_device *mdev, int *alloc_fd)
 {
 	struct media_request *req;
+	struct module *owner;
 	int ret;
 
 	/* Either both are NULL or both are non-NULL */
 	if (WARN_ON(!mdev->ops->req_alloc ^ !mdev->ops->req_free))
 		return -ENOMEM;
 
+	/* Snapshot the callback owner before unregister clears the devnode. */
+	mutex_lock(&mdev->graph_mutex);
+	owner = mdev->devnode ? mdev->devnode->cdev.owner : NULL;
+	if (!mdev->devnode || !try_module_get(owner)) {
+		mutex_unlock(&mdev->graph_mutex);
+		return -ENODEV;
+	}
+	mutex_unlock(&mdev->graph_mutex);
+
 	if (mdev->ops->req_alloc)
 		req = mdev->ops->req_alloc(mdev);
 	else
 		req = kzalloc_obj(*req);
-	if (!req)
+	if (!req) {
+		module_put(owner);
 		return -ENOMEM;
+	}
 
+	req->owner = owner;
 	req->mdev = mdev;
 	req->state = MEDIA_REQUEST_STATE_IDLE;
 	req->num_incomplete_objects = 0;
@@ -337,6 +354,7 @@ int media_request_alloc(struct media_device *mdev, int *alloc_fd)
 		mdev->ops->req_free(req);
 	else
 		kfree(req);
+	module_put(owner);
 
 	return ret;
 }
diff --git a/include/media/media-request.h b/include/media/media-request.h
index 43ed18c11b51..12fba39f2d06 100644
--- a/include/media/media-request.h
+++ b/include/media/media-request.h
@@ -49,6 +49,7 @@ struct media_request_object;
 /**
  * struct media_request - Media device request
  * @mdev: Media device this request belongs to
+ * @owner: Module owning the request callbacks, pinned until release returns
  * @kref: Reference count
  * @debug_str: Prefix for debug messages (process name:fd)
  * @state: The state of the request
@@ -64,6 +65,7 @@ struct media_request_object;
  */
 struct media_request {
 	struct media_device *mdev;
+	struct module *owner;
 	struct kref kref;
 	char debug_str[TASK_COMM_LEN + 11];
 	enum media_request_state state;

