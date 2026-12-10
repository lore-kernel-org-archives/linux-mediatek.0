Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9C4606A334
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tcJV/lkE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHlRShBM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=; b=tcJV/lkEWKySgR
	fZ+f00brTA/dDAj+GWEBmx21zwCKFvAsTbxrJfRTSH9nqNMTInGN4iTAcQLf6Ji/dOu7fNDGUy7bS
	xSXkOUrwMN/i52xTq46cT/0zmuXNgAecUDuIoCmHOfSram5yr3KST0h/0xdB5xc6dzbcW4aDU1CYD
	rUassIeG3bb0tzAICUc91UvCowgG4VBegs3/GvgsMp187O2TXOMVVhjyMt5AbhXFuaKxukgoHXQmO
	+YsJgm3WMGhkIgiC1be7Ou7ytIZGjeIu6PW2xZn1JXSlBQnCDChQ8DQQNgNGh0ZR2jzGpYGYMWnx7
	hwxIoMTj1+xjFtKX+Mdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq0-0000000DUby-0icV;
	Thu, 10 Dec 2026 00:16:44 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRpy-0000000DUaJ-0VxP
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:43 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-15ea896ddc8so106999c88.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 16:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861801; x=1797466601; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
        b=iHlRShBMeYphLjvAayp3awTWGoZpAn2PrMnVUjWPEDJdRWNJd6jaNdV8s8iVUk4RTM
         skBLGkUbS5/egACzADJ/6OL8FOZT8GcWv/7xcv2MjGCNybQ5HwLcQlSkbSZ+jas9IrAn
         rpU2syV9zMCUSdrThg37DD3lBdWhG2D9QJ0PgLcOsW9WUMegvlZg/bbonTQpNKyCGCCr
         lcp88BbSxbVUkGtoIKyjg6qto+4H1eQvDIcxOJ4f6klYRps1BZyiS3kFY7aZdIuyfV9j
         K/JRWxC0eoz730MNzeDSFMF86xmxEg1A0Kx6yu2F75CfGz1MI3FwZOGh3HiAh1faSWna
         Yd3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861801; x=1797466601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
        b=YGzMU87/5VGkE/nDHNx7HtAefQtdDKCjv1dXAZU0o0hj52mfkhlxpFUXUXqpwtQARY
         m+JrGid3Ukya36iapIUfNUhuJoTIjcEN/0QEAkWQOABADPoqr2LEJmsMwWwaCETV00xM
         ggNBeuD199DtLaz0dwFkyiFMMZV6AIXJjg/dmAdW6K3swdU69LykV0bVkS6n2j0TmYJF
         tNuLYp460Neua7+d5hrhSB0gyUrGCQcJcHNZBMljz2TSzm3bXax0l0quNofv6UVFiq9o
         /abTl4zUgFAeun0EZRtw4aZgWpj7ZL2QqVlAhWWnno7pJKjKWCVZs7XMEO9U3b9p04ei
         OQJQ==
X-Forwarded-Encrypted: i=1; AL+hErGbGMtUoBP/kHpf8huKKeNRH/BdelJibnqG+ahjcMZXjjrmyOzcV/FgNx/x7dWr2RAWIJbYRsTTxicYNtCFaQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGtOw8Sgp5uRQtdtG6F94ig1Xe4ttEa+dNxM44duowXh7slPGmM
	grkcx+nsyzhDd1LGlFFAC/elW8WmU2jXWQMfso42q9G9DLKtIMbe8pl3
X-Gm-Gg: AZFdTZe/IRjbiUh5MCrXVGuxqv3ybs8cB4qe/HNhB4nCzfu6nvFNigzHK/k82iUPTh7
	e8dfO0pG9QGu/cnIKrSlDtBxf9eWlPo404WDCueVoJ+oz4eipASgAIvJPtvx1MCB8pdiBYRpH+e
	K84jMYSK+yl8Ge7iYvpZazhz2g0wsJv5TbU89YnHfGXj0CzG0Yl0mY2v+y5Xy19Z5JqD2Q9Iafj
	8YmhileGOgn0BjZLmh6XrpVlETJEmwil1gKIJneskk/FdJMoQFFZODKoEb0GAR/NtdN+Nqtra7F
	Yu1SwqeA17OwPW4m/HPry9WgRxaSlDW176uiagxYzsii3+A3VTEJAgE3imfHOI+J7aAd529cYf1
	+NNO0pUMiJjHpC/jX3LpcXPK3rKotonKBkH4161Ut7RWM5g55ZgbCxGv8CWOyMII9DAhjfWI+tY
	VoBfvqpRJjobycppkxHafkVh1g9csD8zAmipOKs/DDhPkINGW7QlWtK+IJq17A1/otgiyQm/XTg
	7PYY2AzcOu8MD+9XbouBy+36CsHNBD4bGEcemN6VXwMzwmHX7g2IyWd/jP2vV2ZmFMgcHzCZyIw
	6rt0EFxekRoY4Ul9IEykGalqxr0axfwta/QKnhPmQMwtezN2ZoZ57ZUrxwCbpc0XGXM4/fpZGTy
	mG3et9UpxHyXArRePTikhmg/KOcNgzkAJEl9M11mYum/qODa50acG/RileHT12kwhdl/u6eawB1
	AJsC2N2vHKwjH6QC9vGXkGMG4=
X-Received: by 2002:a05:7300:e9d4:20b0:378:1191:43ca with SMTP id 5a478bee46e88-389bc57608fmr4429475eec.18.1796861800963;
        Wed, 09 Dec 2026 16:16:40 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:40 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 1/9] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Wed,  9 Dec 2026 16:16:11 -0800
Message-ID: <20261210001619.110708-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161642_167666_3E32D3DF 
X-CRM114-Status: GOOD (  11.42  )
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

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL). mt76x02_mac_process_rx() flags them with
RX_FLAG_FAILED_FCS_CRC, but it still assigns them to the station of
their WCID and marks them for block ack reordering. mt76 reorders them
before mac80211 sees the flag, so a sequence number from a corrupted
frame moves the reorder window and makes the good frames after it look
old.

Don't look up the station for frames with a bad FCS, and don't mark
frames without a station for reordering.

On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
interface with "flags fcsfail" made the AP lose 3.3% of the pings from
the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
3.3% of the UDP packets were lost, and none with this, while the monitor
still received about 3000 frames with the bad-FCS flag in every run.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c    | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 158aa356b710..2a9b51c8e251 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,9 +809,17 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
-	wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
-	sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
-	status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	/*
+	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
+	 * interfaces. Keep them away from the station and its block ack
+	 * reordering: a sequence number from a corrupted frame moves the
+	 * reorder window and makes the good frames after it look old.
+	 */
+	if (!(rxinfo & MT_RXINFO_CRCERR)) {
+		wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
+		sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
+		status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	}
 
 	len = FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
 	pn_len = FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
@@ -847,7 +855,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 
 	mt76x02_remove_hdr_pad(skb, pad_len);
 
-	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
+	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
+	    status->wcid)
 		status->aggr = true;
 
 	if (rxinfo & MT_RXINFO_AMPDU) {
-- 
2.56.1


