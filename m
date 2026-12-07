Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AAF606A322
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 15:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SRCVlf6t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUPOh1Rb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nIFhD+hDXov/wh7zqATloX+qYVAB9c8uSc0V7qqG6xw=; b=SRCVlf6tIzw7RH
	M1EOo6avswvGKyJk6a+3O/yhdZyb2FCH7r/e1EVGGBuZ6824I007BFWq8CuMa2gDLO0Y9U9zqcWyX
	abs+1Pgxgr8jtOb2QgehxfYvh5Y4u4CItzWyKmBxsr+NwmHSGR+d7UE7COE+zO1MyC9Wd5J+RE+ux
	4ogDjjXXbbUkzN6jbs88p5C6UV7m+g3zDR2/J09qm7Rtg+Z/kxyg5cgS2b67C3qaqfszUKsbBXMxV
	ZyrM5yohRvEiIbSLHHaXPgb/U739paNsTrxxHrO/F1saz1244OSmcWdtkBZe9i8pmULfHrcYOFDiN
	kp9SaQvy4l2rRz/zAafw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaayh-00000006J2S-32q2;
	Mon, 07 Dec 2026 15:50:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaayg-00000006J1m-1W6x;
	Mon, 07 Dec 2026 15:50:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1364144DE9;
	Mon,  7 Dec 2026 15:50:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB191F00A10;
	Mon,  7 Dec 2026 15:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658610;
	bh=nIFhD+hDXov/wh7zqATloX+qYVAB9c8uSc0V7qqG6xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fUPOh1RbIDX7+Yjnbm1MNHYm+8Ez/1+MLArRDS6WQTnClGXWvqjSd6Yu2sA2MOnxi
	 kjIoPqd5yaYhvGOYfrScsHPo4PvpCluEBBpwHC7YzrWdsrlF/H0TqyXSS8IX6Q7IGf
	 nmNR/2ddOWZWZYiu2+g02keUhw/sqwzEKbF78s2WRmRNSsmZoJgOuTY5Mif2IhPaEI
	 KWMXeYdDqAL9IP+uyUsY3U5xSdWgkcx9dijldIpDbgeiKje1xVocgl0++qDXN4Fc1F
	 9H+15YUTm+rboibgaOWz4GL3geYQYCfKHSsP5AHLF6r9wUttIv5D3AKqWeTaLOk/Fu
	 DRDPqLTPhGxAQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sean Wang <sean.wang@mediatek.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chris Lu <chris.lu@mediatek.com>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH 08/10] Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
Date: Mon,  7 Dec 2026 15:48:29 +0000
Message-ID: <20261207154915.2417-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

btmtkuart_recv_event() dereferences hdr->evt (pointing into skb->data)
after passing skb to hci_recv_frame().  Once queued to the HCI core,
skb can be consumed and freed immediately on another CPU, resulting in a
use-after-free.

Save hdr->evt in a local variable before calling hci_recv_frame().

Fixes: 7237c4c9ec92 ("Bluetooth: mediatek: Add protocol support for MediaTek serial devices")
Closes: https://sashiko.dev/#/bug/linux-4e83c7db-4df9-4f07-bb5d-ef11814dd8f4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/bluetooth/btmtkuart.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btmtkuart.c b/drivers/bluetooth/btmtkuart.c
index 744a87acaadc..4166c62ce8a8 100644
--- a/drivers/bluetooth/btmtkuart.c
+++ b/drivers/bluetooth/btmtkuart.c
@@ -211,6 +211,7 @@ static int btmtkuart_recv_event(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct btmtkuart_dev *bdev = hci_get_drvdata(hdev);
 	struct hci_event_hdr *hdr = (void *)skb->data;
+	u8 evt = hdr->evt;
 	int err;
 
 	/* When someone waits for the WMT event, the skb is being cloned
@@ -228,7 +229,7 @@ static int btmtkuart_recv_event(struct hci_dev *hdev, struct sk_buff *skb)
 	if (err < 0)
 		goto err_free_skb;
 
-	if (hdr->evt == HCI_EV_WMT) {
+	if (evt == HCI_EV_WMT) {
 		test_and_clear_wake_up_bit(BTMTKUART_TX_WAIT_VND_EVT,
 				       &bdev->tx_state);
 	}
-- 
2.56.1.915.g69d5ec7298-goog


