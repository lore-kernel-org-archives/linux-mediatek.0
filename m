Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3934606A329
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 11:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0VHou7vV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QI6nKbQv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=s/Sm2ILUUM2rg41aQ6ThZjYIOZzCMuu7x1+8wxzVPNI=; b=0VHou7vVv1YT4OQFHTODYgQKae
	KwzCmNUHZcHANcR9pSAs2dol1uXXYLmPLhZDMGBnPfg9mG6wKpn41YtGXUqpNB+FL5z7EhDxaOZh+
	LsvnhDEcYAU9M+tG1KQJkK/bK+HuUiUfbJxvT0XtkHQSsi/ZIF7thJrxZj8VoNN33Z/Fgl5d/nb8s
	eaaicqSCGrkJThhVnUHoUbDSpsPSOe0uQjEMx9bFdfWysokdlZcvBU7uSg7wTi0TU5mXiw1ZUpPm9
	QTGcX04X5dz+atR/ZGTeEfW6PhK83EZT4K113P0w8vkz7VvJYPeh/LfeyAT9tK4NHgMgkY+ZvVIku
	erSEAQoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9vH-0000000GdoP-1nGb;
	Thu, 17 Dec 2026 11:45:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9vF-0000000Gdn7-3KjY;
	Thu, 17 Dec 2026 11:45:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E86B42DB4;
	Thu, 17 Dec 2026 11:45:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797507921;
	b=jbY9o9VDYbmMqscdlVH6d2DjbR9L09SNhpq6xkA51zhCKTEpz+PG7p2uH7+BuhxUt3hG
	 lxEX0FnC9z7A1KyoLjB+DuUSXeJL1AXdNWGNfRpD+Ab3QJWnMQBg9tof1d9o76PJxdOo/
	 68jBmGeKGHEFdr3NHp5DN+IXuZf/v18A2tsQLh+eMtGNfzB5FF6mRANzu/11feOv9ZemJ
	 juMKTicBrbKjb8NbBABmf0eKzxJqRqr2PeWl41T9hdhYgswtJZZKpKd/yuzLYjG/srIwd
	 yuHiiIMW1275hRWJjDBPXHwZJ7rBKlagGwCy8sd5AhAIGJg+jCRyzWNJtfV0rq6QllQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797507921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s/Sm2ILUUM2rg41aQ6ThZjYIOZzCMuu7x1+8wxzVPNI=;
	b=GLuhZcCqcVN1ojBf6McC7Dwjf/pPYqgOnv1M+wTxlMfA5AOQraw1DVhKzcECrU/ARMym
	 zpClCXTeZiSdxSHDjs/Fq2pyQqR0/HHJHMfIpt2MdQXOZhJypDdarCSG4vwVTBdOiOidk
	 3Zk5M50zAcuHNOVbv852N1Lpi9RqXUQtcMPwYvdNJwiytEbSmeIItbUGZJfIjF7rkopOo
	 D5HsuIEntI5D13kkutlCsWhc5P2Y4sucowv4Xo8RI/2eiImZsAZiwka+Eab2kjN5RX2HT
	 IyUlFciggXo5BwCSQ/ZSq+LOyWie7OAIhoIe8PGvXAl2jSiLf0KZ7sDKQqvQuthtdwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BFBD1F00936;
	Thu, 17 Dec 2026 11:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507921;
	bh=s/Sm2ILUUM2rg41aQ6ThZjYIOZzCMuu7x1+8wxzVPNI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QI6nKbQvlfA8XVv5Hf0TuFChgwxuekEFfBVY/y0Q7cmvxAYHHozdg5JaJVFrJ/Cau
	 kagp/rETxGaLChcB0xEblOO/jMJnw2fQ2NagfyqfjBoxvKz870VA3fFwHHeXIVXZEy
	 TZudfOskCPuWBq1WKtOfq/DQF8H5Gc1FSiOkmqamU2Qa2uvnVr0s8jmiqlFUOh6L5E
	 +dYjMBNr16SHLLynbluzEks1y6oaKkqfjnWsX5ItDEVenK+0tEVOBaDxpU61xYwzZa
	 uYZ/u1m3iR58gprKDHgd3QBSnGrToBsooTi8KmsdD9vp7NUrayKFkswdfd7/EgaaQu
	 MAtE363LACDHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D96F754C03;
	Thu, 17 Dec 2026 11:45:19 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 19:45:19 +0800
Subject: [PATCH mt76] wifi: mt76: mt7996: fix out-of-bounds read in
 mt7996_txbf_stat_read_phy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-mt7996-txbf-bw-index-v1-1-c5554fa9905a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAE7LI2sC/22MQQ7CIBBFr9LM2kkEU7Bexbhg6NSOiWgALUnTu
 wu6dfl+3n8rJI7CCU7dCpHfkuQRKqhdB3524cooY2XQe22UVhbv2Q6DwVxoQlpQwsgFe8dOHYi
 tOjLU6zPyJOWbPUN9GLj81vSiG/vcis0jlxgpuuDnNv1tNwe27QP5yxPRqgAAAA==
X-Change-ID: 20261217-mt7996-txbf-bw-index-5aea13be718e
To: Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, Sean Wang <sean.wang@mediatek.com>, 
 linux-mediatek@lists.infradead.org, Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797507919; l=1634;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=gBB+YHMg3Y+TrsT/OiTz5xWV9OVSHPJ0DlGHV/8GCus=;
 b=DyEfpaz1MGIzxCbheSfv/vMyajNdmXKLKtoDxVln3SMkcoXANzfd7RBx8YOht7+pJAHCaeqdH
 Ngzrg7vXWqQBsT/QH9BItGN9ehZJ6prb38k+j+ApDrWJUaP1dJDDp/c
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: maoyixie.tju@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maoyi Xie <maoyixie.tju@gmail.com>

mt7996_txbf_stat_read_phy() prints bw[mib->tx_bf_rx_fb_bw]. The index
is the 3-bit BW field of the MT_ETBF_RX_FB_CONT register, but bw[] has
five entries. A value of 5 to 7 reads past the array, and the pointer
read there is passed to %s. A register that reads as all ones gives 7.

Print "unknown" for a value without an entry.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index ed8ad5652197..71948bb25014 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -479,7 +479,8 @@ mt7996_txbf_stat_read_phy(struct mt7996_phy *phy, struct seq_file *s)
 		   mib->tx_bf_rx_fb_ht_cnt);
 
 	seq_printf(s, "%s, NC: %d, NR: %d\n",
-		   bw[mib->tx_bf_rx_fb_bw],
+		   mib->tx_bf_rx_fb_bw < ARRAY_SIZE(bw) ?
+		   bw[mib->tx_bf_rx_fb_bw] : "unknown",
 		   mib->tx_bf_rx_fb_nc_cnt,
 		   mib->tx_bf_rx_fb_nr_cnt);
 

---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261217-mt7996-txbf-bw-index-5aea13be718e

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>



