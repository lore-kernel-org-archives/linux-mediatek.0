Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759DF606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 06:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tv66fovz;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gcfM5/kC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1CYpyUyu4aY1P2dvd931YgfrT6n8Tk3ojdRkmGRmcg4=; b=tv66fovzGq+HCubPEMxqkXXBSg
	JMh3EIlC+FNHyiQNz1j9+VLzUkP8oC4bLGK1UNjAj2z9u63SbBzAiwMBx6suwll9FaIuljS1WmXH/
	MH29tMsgcGstP2Ipq5ctptQXWGpJ9Bh1iL7MgWyMPpivii4VYl5qj4FIzYbdtzx33AYnqhliwtuho
	ZRZhqYYscL/4Xs20WUMtccX4KH1DH0EknVdjUh8qW7nabr6QjXm1D5fQE2W9SvRB4kCS9PUap68wZ
	ZzM8bwQKq0dEVWhbJr36PrdyoEbvgaa6s0HAPwLkuuHyF0HlriUdH6d3I7okISbGCtAyGYr5a+jMH
	K2hTJSTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdM3g-00000009j9m-3tTF;
	Tue, 15 Dec 2026 06:30:44 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdM3d-00000009j8L-3k27
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 06:30:43 +0000
X-UUID: 07b5c9b4f85111f1a170bf5142e12a73-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=1CYpyUyu4aY1P2dvd931YgfrT6n8Tk3ojdRkmGRmcg4=;
	b=gcfM5/kCkuHWLFO5YW3KbASjwZEQnpFGHfw8E8abOxw9Zwx9qcAvidqMLNx8y7AlYZiOGXvKh00CJe0Jfha5QQLhdnktvC+l2cqbJM1bwBsqkdBcXUpu3HkqIBemEAo0HvnU9qcx7Nkwcz4so/YM2Qh5U6WavlBQRDcJBHgJNd4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:593914f9-df15-4399-8b99-2965b9d3c34b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:0ecc7d3e-0717-4ace-9c2e-e921462c824a,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 07b5c9b4f85111f1a170bf5142e12a73-20261214
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <eason.lai@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 895134931; Mon, 14 Dec 2026 23:30:33 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 14:30:30 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 14:30:30 +0800
From: Eason Lai <eason.lai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<kun.wu@mediatek.com>, <deren.wu@mediatek.com>, <sean.wang@mediatek.com>,
	<quan.zhou@mediatek.com>, <ryder.lee@mediatek.com>, <leon.yen@mediatek.com>,
	<litien.chang@mediatek.com>, <jb.tsai@mediatek.com>, <eason.lai@mediatek.com>
Subject: [PATCH v1] wifi: mt76: mt792x: fix RX race against mt792x_stop()
Date: Tue, 15 Dec 2026 14:30:26 +0800
Message-ID: <20261215063026.358242-1-eason.lai@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_223041_940122_326E4E2D 
X-CRM114-Status: UNSURE (   7.53  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "eason.lai" <eason.lai@mediatek.com>

mt792x_stop() clears MT76_STATE_RUNNING but does not wait for an RX
poll that is already running. Frames that passed the RUNNING check in
mt76_rx() before the bit was cleared are still handed to mac80211 from
mt76_rx_complete() after .stop returned and mac80211 cleared
local->started, triggering:

  WARNING: net/mac80211/rx.c at ieee80211_rx_list+0x73c/0xf88 [mac80211]
  Call trace:
   ieee80211_rx_list+0x73c/0xf88 [mac80211]
   mt76_rx_complete+0x1cc/0x3a0 [mt76]
   mt76_rx_poll_complete+0x314/0x5e8 [mt76]
   mt76_dma_rx_poll+0x1f0/0x8b0 [mt76]
   mt792x_poll_rx+0x74/0x150 [mt792x_lib]
   __napi_poll+0x44/0x328

Call synchronize_net() after clearing the bit so any in-flight RX poll
completes before .stop returns.

Tested on mt7925e: toggling a monitor interface down/up on a busy
channel hit the warning twice in 1000 cycles before the change and
never in 3000 cycles after it.

Signed-off-by: eason.lai <eason.lai@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt792x_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_core.c b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
index fc96ea5805c5..2b3792cc7479 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
@@ -277,6 +277,9 @@ void mt792x_stop(struct ieee80211_hw *hw, bool suspend)
 	}
 
 	clear_bit(MT76_STATE_RUNNING, &phy->mt76->state);
+
+	/* wait for in-flight RX polls that passed the RUNNING check in mt76_rx() */
+	synchronize_net();
 }
 EXPORT_SYMBOL_GPL(mt792x_stop);
 
-- 
2.45.2


