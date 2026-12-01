Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D9E606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 02:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Smqi2TFy;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=QE+mpPn3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ga2njIz6ZZULMBuK1NMMNMMLTqwy/P784wVbmR3HqBE=; b=Smqi2TFyH+wsTBMSERdBbXeJN2
	Pm373W2lM3ATqeQoL7rrV4PKsWhPjCZx6S5z9UrKY+j01s5chsK1CMqWrRwJgbvnhjkFW5gBk8kDo
	qRwy9PCBgWN+U0HzsVxiT7FCire3m78DJKgaQKzfPepFhbxR6rcOkFCuueHup7O3zY7KlrB1zdkMG
	+OudlfgmPagFMOZs6Ej4UB31kJHLLfHZjy1rRRaJsZqQJmb6uD5sp9rte0sV3DNXrfincAS71wOeq
	FZEvpoHrWQ1glR2UBDnjZGbIPqQmw88v8hkvlVENHV7ZPB0nQHywzr1sR20EDpwVwd/z+uXd2fFVh
	t2uJKExw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDNt-00000006Ias-2ssZ;
	Tue, 01 Dec 2026 02:14:24 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDNn-00000006IaO-1mnc
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 02:14:20 +0000
X-UUID: e3f5f028ed2c11f1a36277631523a8d6-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=ga2njIz6ZZULMBuK1NMMNMMLTqwy/P784wVbmR3HqBE=;
	b=QE+mpPn3AhDi9WjxN1wulVA6ZiYXfAe6EBqTz3Kfv+iS1aFeATuNVxQfLVYp/iV6n/KrbYwemrBxUfK5BuR8kXRcoT+8qC/WbzAy9uis+CMi0pcwlH8vCvRZRPmkeTFr5vWm+5ItWHI+w697LVzD6qyzElqcFl5AVrBuv+XaJBw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:e1cc6014-0ad0-44d5-a004-76feed4370d6,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:b0318ac,CLOUDID:4a7f0367-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e3f5f028ed2c11f1a36277631523a8d6-20261130
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 298127802; Mon, 30 Nov 2026 19:14:08 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:14:06 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 10:14:06 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <jared.huang@mediatek.com>, <jb.tsai@mediatek.com>
Subject: [PATCH] wifi: mt76: mt792x: use sysfs_emit() in thermal temp show callbacks
Date: Tue, 1 Dec 2026 10:14:04 +0800
Message-ID: <20261201021405.396872-1-jb.tsai@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_181415_482229_265997AA 
X-CRM114-Status: GOOD (  11.86  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jared Huang <jared.huang@mediatek.com>

mt7921_thermal_temp_show() and mt7925_thermal_temp_show() write the
temperature into the sysfs buffer with sprintf(), which does not know
the size of the buffer. sysfs_emit() is the helper meant for sysfs
show() callbacks and bounds the output to PAGE_SIZE.

Replace sprintf() with sysfs_emit(). The output is at most 11 bytes,
so the behaviour does not change.

Signed-off-by: Jared Huang <jared.huang@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/init.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7925/init.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
index a87ebcff547b..63fdc45e21cb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
@@ -28,7 +28,7 @@ static ssize_t mt7921_thermal_temp_show(struct device *dev,
 		if (temperature < 0)
 			return temperature;
 		/* display in millidegree Celsius */
-		return sprintf(buf, "%u\n", temperature * 1000);
+		return sysfs_emit(buf, "%u\n", temperature * 1000);
 	}
 	default:
 		return -EINVAL;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index ad51f71babd7..710fb39b5100 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -28,7 +28,7 @@ static ssize_t mt7925_thermal_temp_show(struct device *dev,
 		if (temperature < 0)
 			return temperature;
 		/* display in millidegree Celsius */
-		return sprintf(buf, "%u\n", temperature * 1000);
+		return sysfs_emit(buf, "%u\n", temperature * 1000);
 	}
 	default:
 		return -EINVAL;
-- 
2.45.2


