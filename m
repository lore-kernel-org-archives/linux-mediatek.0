Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B6C606A32E
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 02:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bPtV1kfV;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=mKqmkIiM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3h7V9tCRlR70TPwn03cDMCyDLK6xOUbi/u7F/YoIS0o=; b=bPtV1kfVNPOQxBQ3wC76ZXgdHu
	CNhd0GxCbQXdsazGJbXmh2XTSC2S8DSczE5hE/fiZgJ9Nf9Cd+5ptEJ0dcbvlOQQUSiCmk68L3aft
	ApqBoKGBHN2PtDAo5IHtdNAxshuIC+n9kMQ3j63BYput/wR0y443IKro9MonhTfff6MflBqFYeaI5
	xN60A2eWJQoebe1ArrOasF/GnMY6VRuQc4j4qJkUL/Z4pBKa6bYeBW0IV+KSHtKDfCQ5jwGpQ48/j
	TPJB9dNu8WXoehywec+Uu3TZ8HR/Jernu8MfeaMS51zqaMaUc4GNa4+b8YOcerONRkNhpvbmDmOAC
	HDRAn3EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejwV-00000003v94-0mpR;
	Sat, 19 Dec 2026 02:13:14 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejwG-00000003v5p-1Pv4
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 02:13:02 +0000
X-UUID: ac4dc05afb5111f1a170bf5142e12a73-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=3h7V9tCRlR70TPwn03cDMCyDLK6xOUbi/u7F/YoIS0o=;
	b=mKqmkIiM4i7F01AUHgHX9744DgnDMa9/mnwGA8yvGQI0ieGHKyWD1VSnWzzI19TlltF9TwDbKMzcZ/4AuF2zwXyMKpCg3BcgoGGjyGRZ6jQEtgzL/8+VbWC50X0By8KoLJWIYFXhZpWu/Y0vYgq90EYVjCYhcZ8nT5TjTsK/qmo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:a5f8d17b-192b-4371-b9cd-7cf31b2d9365,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:e8cca054-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ac4dc05afb5111f1a170bf5142e12a73-20261218
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 353281631; Fri, 18 Dec 2026 19:12:42 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 10:12:40 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sat, 19 Dec 2026 10:12:40 +0800
From: Chris Lu <chris.lu@mediatek.com>
To: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg
	<johan.hedberg@gmail.com>, Luiz Von Dentz <luiz.dentz@gmail.com>
CC: Sean Wang <sean.wang@mediatek.com>, Will Lee <will-cy.Lee@mediatek.com>,
	SS Wu <ss.wu@mediatek.com>, linux-bluetooth
	<linux-bluetooth@vger.kernel.org>, linux-kernel
	<linux-kernel@vger.kernel.org>, linux-mediatek
	<linux-mediatek@lists.infradead.org>, Chris Lu <chris.lu@mediatek.com>
Subject: [PATCH v4 0/2] Bluetooth: btmtk: Faster firmware download over USB bulk
Date: Sat, 19 Dec 2026 10:12:37 +0800
Message-ID: <20261219021239.2253-1-chris.lu@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181259_789882_6B84356B 
X-CRM114-Status: GOOD (  12.50  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Download the MediaTek ROM patch sections that are marked as bulk mode over the
bulk OUT endpoint instead of 250-byte WMT commands, which roughly halves the
device setup time on MT7922.

Changes in v4:
 - Drop the second patch of v3 and go back to the two patches of v2, which
   v4 is based on
 - Handle a system suspend that races with the setup inside the bulk download
   patch: the bulk transfers and the control transfers that poll the DMA
   engine go through a helper that keeps them on btusb's tx_anchor and
   refuses them while BTUSB_SUSPENDING is set, so that btusb_suspend() can
   kill them
 - Kill each URB once it has completed, so that tx_anchor is not used
   after the helper returns
 - Do not reset the controller when a system suspend cut the download
   short

Changes in v3:
 - Add a patch for the suspend handling, in reply to the review of v2
 - Reword the suspend note in the bulk download patch

Changes in v2:
 - Hold a runtime PM reference during bulk download
 - Check the WMT END status

Chris Lu (2):
  Bluetooth: btmtk: Move the UHW register helpers up
  Bluetooth: btmtk: Download firmware sections over the USB bulk
    endpoint

 drivers/bluetooth/btmtk.c      | 369 ++++++++++++++++++++++++++++-----
 drivers/bluetooth/btmtk.h      |  73 +++++++
 drivers/bluetooth/btmtksdio.c  |   3 +-
 drivers/bluetooth/btusb_main.c |  95 +++++++++
 4 files changed, 486 insertions(+), 54 deletions(-)

-- 
2.45.2


