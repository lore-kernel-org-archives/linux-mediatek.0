Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FD6606A689
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 11:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WB8F+2+/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jm/o2MYL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IVtZclwtR0YbjXnV/aoTuqY12oO/zebvh34y0n39uiM=; b=WB8F+2+/qxOo82
	5e1ESE6w4HZQC1wBl9qawL+KPP8X1qTG1S2QPO0ZJsN7SQVZbs/TxK9ewq19N3aDtKQDuOdSWGs/E
	zeW4NSddHwi4NYjlpVMXMyhuJro17VtF88sh/LFCEA1nQeM7v6ZvA6cImFj/CbdOjKVmCGHETAsmv
	166go0SVL5x/ovnk06+Q/I9fVnWCGaCZQ7dRjmxcFO7aHAU4Wbc1BemVVdCLXy9ThN0jb0cjkqyxn
	puXNMsUjgP+N4igh4BScotMELZ1zhSZHYFjc28VU286YsXRrE8TLdq89uvNMKfQoOxL8F6cjQ5pgI
	WxNovpgot8q6mCpCbxpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatp5-00000008u3C-4BhD;
	Tue, 08 Dec 2026 11:57:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatp4-00000008u2a-1CUx;
	Tue, 08 Dec 2026 11:57:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 995FD42495;
	Tue,  8 Dec 2026 11:57:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2B11F00A04;
	Tue,  8 Dec 2026 11:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731049;
	bh=IVtZclwtR0YbjXnV/aoTuqY12oO/zebvh34y0n39uiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jm/o2MYLHSs8pZElOGYCS3blq0ACwHrrkk+9Liu1Rj+mYIIK6SJiwArnGoPw07K5H
	 W5TmPA/WtpF03TfaBm1HpwEwa6QAPHhIYjLIlgfBtkWeQrOQzWmHVlgJyMpwh5TMWk
	 ex7UFl5ngc1FL44CiU2aHVr5cSDaYrcubSkpfhIYYFhUjB7GUUfYg2PsFK/khe2nM3
	 K9z5NB13wXPq7ILRVhHDGjxjG1y0EtdqTevhGPzvxLRgJGwI7bD8FDw71QlaMCxNeN
	 C8NVdC38Jj/UqW9h4g1/NfLXkmxDYvykZ6H6DwPmWDE17XBc+HZCivXS0v2IIrGrU1
	 LhFc/pzumXy5g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sean Wang <sean.wang@mediatek.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Arnaud Bonnet <abo@medichon.fr>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 6/8] Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
Date: Tue,  8 Dec 2026 11:55:57 +0000
Message-ID: <20261208115641.3436920-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208115641.3436920-1-lee@kernel.org>
References: <20261208115641.3436920-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/bluetooth/btmtkuart.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btmtkuart.c b/drivers/bluetooth/btmtkuart.c
index e1f6b5f42f0f..85c142748663 100644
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
2.56.1.987.g2ec0ab4260-goog


