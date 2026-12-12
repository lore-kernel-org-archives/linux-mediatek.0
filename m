Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0368E606A31D
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4KbfV5/y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgYR95zK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=; b=4KbfV5/yrB/qDq
	wFqMucQZFbK0yEchd0eQGCGNn77uBTicSyGBNKGLSVo+vm2jbHxBTLpGWRCM23toTJU8g4gN+LxEV
	KXpQaSjMIae/afDp9QOhsKeP9Z+Qu100w9/fZstYn1/VPm4h54kFouvndUBtHrKhkLo0JZD71fBwN
	33NC/p0kbd2B0EYO/2kiAE3eRSx6YKCv1H8A0HobKcjdJclvNiUumjjxlJbswtCQ9VVS5f2AhSPa/
	zRTLN7FsfqFGEqAujr5AWQpKsdT43DTy2cymbJzRAi2xWFI4eC3hB70P9zLb32g/RRACfuRXnDNfz
	v4NVDkfmOZKNqxiydw2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9P-00000002VwK-2o6c;
	Sat, 12 Dec 2026 04:56:03 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9C-00000002VeI-0iB9
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:51 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f020d0169eso7884105ad.0
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 20:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051349; x=1797656149; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
        b=WgYR95zKFV0tByTjg61v9W45DaGcF7VHD8XxWSi2tXR/ediIFyjvptqliN5OP7RWKI
         yet5X5npXgToeiDuuZCKpJfj1lXT6vMWE4oGVoKN8FpI9WGnOwfan7l/bdlRd73WP6Nc
         58umhsCRgVBDbuzZyB2xjg69NFc2XEz+IlLZSK614oqM7IByeXz3skL4+RVKOpPFDjBe
         0JFpG88hJtv+QVQdDTfURYAyNMTmzIJXCyrLTsTLc1oEsR5OHhp7lXvB2BQ1j+0Liv4Z
         HimYGRP5an5MJmGzJBnVRNeoZQXE2MYsWg9R0zEHT5T2pT8LykK0SfI90pKpuEE4VdrE
         hQuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051349; x=1797656149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
        b=QPgCtgr8B0I4VkLYGxxYdtJfWcxMwQxD2Rt8D1oXFvqK8iWgX9WSpr37b14/w9E51V
         cTNdouZnSAyC2jKKqOyypkUTjRWSBGlaTICrOCyk/NJoNDztQEgMVUdw9VAzK1McYFd1
         YEoceW3ET/S8VgaXtobnEQh3DhJ3pombPxFNpexmj479Sode8OQp3dEGWT+GJI4mUXK4
         ZvF60ujmpeMpTbCNOkcSCVeL4BKOTsgl5kT6QPVU6jLbi+PiDcctBbgrnSoOXS7t+/oK
         YwuWEfQ/qkSPx1R9RLgkgRwHO0fu7apm1S1k9b5w+j7TGBfK/CydF4A2wKnsSi3IiCpl
         OiLA==
X-Forwarded-Encrypted: i=1; AL+hErHa8AUrYwb40L+2VXkNJwjJ4j16TjNsCNQH8JoEsoMg1XnynsNZLARfBc40N5yrk/m1O1Ur7ZTn8Ekra7ixxg==@lists.infradead.org
X-Gm-Message-State: AB4q+uG3A353OFVKDitQxWhQSLam+9dx9QM6sBMbRy7xl5WnlHfQbIyv
	lOLeilEp9EMFfc69G9QEXmhlo9LTaskoRLd1LQUj3CfBXawo3VZFib9n
X-Gm-Gg: AZFdTZcshnLUZceQUHj+agN3jrrLqvCCbDs3F9IdLcREhIEiCVgOPMLQQBxMIkR6s5o
	GHljGqbBW36NTcFwlfggnWsVg4jod6urRof/GKW3DPS0nqJ4rP06W77Dt2+lZ1jC+wRTUFZn5ZY
	6T7BBwaEsWWcF8o40GKnHkUpb+qbUg4vF67aPLiLw3kqF1OZOB/4B5Cwnv4SG8MtWYe4lNP7JY6
	+dH5IuGc4AmKnp4U/Db/H9zoyMRPK/RJVzaw7M5Op3rsgcnBTDnIsvWCWMmINGh6pL5WVPLt7j3
	cdx4xT+OukNOTcRga8nhW5n2aF6roYLxw6dzLYVodsU8lV0yCO3C3TZcqGEq8TE1sM93k4fsOeU
	WG4IyUWKRS5EGWLVoemS+wHza+7LPnFADF5fTnBHggPUOxHR8Jvof/jFQDBZo3y06Lq8eemAFi2
	m9Ef5hEBN5ZFzyH+KNgLbixzNLMEPeNovOs5gndu4P4u8BLhiw/ldEeApbF4BxgglnFFUsOn3r0
	WQUIA1bC2a+0Zjv4gm2bB1hgRhv2bu9165QwwCBtWur2E9yMDb3Hfz9qZ4gbIcurfL42VvsV7U2
	Qum2v1td4E8f5htKT7IUydlSEzkJAyAPJgpo10lRNShmuDGtkQJo6gucIq4G0sBxrsZhZE4sTtq
	tZ9rY+tGOt0kJyoc0fQtKWQQK5jVPtDLO1T4y+OFbM1BHkFr1uifsTOlInuv1VgPbk/0Yzk1zs8
	9lIeZDk4xJkLsieDaJfuYCoDjwRpw5rux73Cym6eVC6Xlz8fb4aLfpHGVDEew=
X-Received: by 2002:a17:903:3890:b0:2f4:659:860c with SMTP id d9443c01a7336-2f4a92993f7mr101715ad.12.1797051349189;
        Fri, 11 Dec 2026 20:55:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:48 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 10/10] wifi: mt76: mt76x02: do not send a CCMP PN of 0
Date: Fri, 11 Dec 2026 20:55:27 -0800
Message-ID: <20261212045527.1437149-11-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205550_398956_2022C482 
X-CRM114-Status: GOOD (  12.95  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt76x02_mac_wcid_set_key() seeds the WCID's hardware IV with the key's
tx_pn, which is 0 for a new key. The hardware sends the IV it holds and
increments it afterwards, so the first frame encrypted in hardware with
a new key carries PN 0. A PN starts at 1, and a receiver that checks it
drops PN 0 as a replay: mac80211 counts it as RX_DROP_U_REPLAY. The
first unicast frame from an MT7612U AP after each association is lost,
usually an ARP reply or the frame that answers one, and the station
waits a second for the ARP retry. The software IV path takes
atomic64_inc_return() and starts at 1 already.

Seed the hardware with the PN after tx_pn. A restart, which reads the
hardware IV back into tx_pn first, now skips one PN.

Tested with an MT7612U (mt76x2u) AP and a BCM4331 station, WPA2-PSK on
channel 36: the first ping after association was lost or a second late
in 8 of 8 reconnects before and answered at once in 6 of 6 after, and
the AP's first unicast CCMP frame carries PN 1. WPA2, PMF, SAE and PTK
and GTK rekeys pass with the MT7612U as AP and as station.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_mac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index de6c7be49ef1..63210b4f2f63 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -123,7 +123,8 @@ int mt76x02_mac_wcid_set_key(struct mt76x02_dev *dev, u8 idx,
 		mt76_rmw_field(dev, MT_WCID_ATTR(idx), MT_WCID_ATTR_PAIRWISE,
 			       !!(key->flags & IEEE80211_KEY_FLAG_PAIRWISE));
 
-		pn = atomic64_read(&key->tx_pn);
+		/* The hardware sends the IV it holds and then increments it */
+		pn = atomic64_read(&key->tx_pn) + 1;
 
 		iv_data[3] = key->keyidx << 6;
 		if (cipher >= MT76X02_CIPHER_TKIP) {
-- 
2.56.1


