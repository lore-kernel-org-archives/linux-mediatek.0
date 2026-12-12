Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B028606A687
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 04:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cg5PEEYn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LppQEdiH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=; b=cg5PEEYnS247PL
	azNzWdTk7z+HslP4RVeL4SgmStQ+sPJK/3BsexVytwjBmleTnwt3/+g4lCbnqBzIu6VWeBOmZpgiT
	Am2e2gvGS2vBUbx05xq+e+JJsF7COhKL1qidYUOiwjayC1Go/6iVrbFg5d2e5r9F1m8iMtyunN89t
	FNN+etwqewpOCr4WUC6ZUuGX+0xG1wlompKy0P89VkI7ddf3Zw0djpNj6qjTcAoL+SN9yWlkyBL1C
	5qv9Gckxc30L9jOToSXWhulHwMlTDC788E8ymM2NGfKLYPLU57bL6SyWI7joto53oRt0Fb7dNYehG
	vqJivArAuvJHJnqnymrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF94-00000002VVo-0Szu;
	Sat, 12 Dec 2026 04:55:42 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF8z-00000002VSk-3y9D
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:39 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f05bc71e01so9692075ad.0
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 20:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051337; x=1797656137; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
        b=LppQEdiHCRm/dg5HDRIBbW/i2//kIUJ8bHSzZbN4kv+aejBfZj7VpbZLreSKCryUwx
         iw1AeZxoSz61Op2FKYjUFYQk5MVN0hof5DifSgfE5m48k3KiuqrK3MsatfPnjZHi0NUG
         +Hym3Xj3674AYZNbxxXVpph4+ypPwAr+ypBd8nMMNO8vJDnxPS7lokQdFv/D/jQA4HZj
         AtDuAmCupAbcVPAsdAdIvfbQS9VBYeRqbhRWixQUAQ7BfmUnUO4M0uEg3Qi6gUFLDqSu
         gUa4ZxRg4k+NSeBJb979QyyYiFTHxHo9UjyUHs1Spc7Mm3rna7Th1XbadnFTk4VcdXx8
         X2vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051337; x=1797656137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
        b=qHmD+T89CTgYWKWVK/ZA+clGIha+8BpnNQx+IFl0tGczBat7joXhwD4bdJsjKlfP4p
         83bprQxsy8GUsXbI8sQk+dvU5Y2f+uvmKdsxSPxj+OontwgqIC/6pNmELl8hkxHXisOW
         G7jimLs5HW4j/TIl4b1Gz8ZFvdHarr0BxuR+yFmmJfZef5a39/Wk3IbZxUwH5D3Fot9R
         pI5DhrfecXSP3/XXXFjaEfJCd40g3mLv/4m81YY3iwm+ISO8UDPO9g/A62eYlP35yyHv
         OefGDD+Ovz1PVw7KETwkWK5BC02DqFyvan72nJmEB0BLJn26ISwtNo74i+YTQi6S+vsA
         yFNA==
X-Forwarded-Encrypted: i=1; AL+hErGUfzhaLgCjL/iKbWbLrNWWeb//jPowt/BUibb7MNoHF7TBTP6E0jU74mSHF6oV4MIZDWCtI2Ts+XfxcKkMZQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEF4Oi/OXllBVpdQanjQapHOnk2mat+Au5bsYNRygDk+/qBoWpU
	OP2m6JS97Nny0bT/CL9aLnUk7wzXfynvQsUaNiXg+8gDRg/o9nBqc3nF
X-Gm-Gg: AZFdTZfWFxbAiFtAvxlu4prPaKrA3tWMx7HEimeMRzmjH1tHDIP/+jTAGSLRRY7RmAu
	Z8HFI7GVZr6nILhfwa5DF9bYCQJAe5amaXU8J7T1ZQp4RXT2rNIZPW7CdtHv6/QzBKY2jvC7NS/
	z3pjSw4gHOyM+JLOM78OLmTpikLQGE4R+9UZ1DbmcKr3dtckNDVCWYBWopstmN3hWkysiBv81Mh
	GDJ5nyX9b1g0boo6qzkHOKtphEiWTaznQ519dlXxWx7o/giz7hTyeHHQj23KX7GoYhCNEu8zJ3Z
	8m6ySCe2IHN9jKI85ouauYbvjjBhOMfvqYBPaBRN5awY/IQUGQOmOp2BuIHmx3WzUuqJuUDjzQa
	Uax+3ETntdSQxAPwbRR5PbbCtke2N2Pe3mDLwur5lAGxZN4MXma//X3q0MDCpmEZuVYs5HQ9Abz
	twye7hfgJe8e7xzNbSKUBp1ffDidjIKqajTgAp+FNv13ohXPsCCuPO0WI3/AW2rNxn89AAMWYWA
	6O6PAP/FvLUjVdHvFGeSSz0aS1zfXN5BU1d4aQ101PJTPkvddIDaeDKZVl/3ArEw7tiK91PsTn3
	z5q4RSyA2UMmqM8RokAWjhGQvYKy1QDZr6ibMJbccOq0GknSWPAGWpHquueJsHf3p7FSRehu0TE
	ixZPOtauc1pNWcqFcEL0HAbJyhgvO+iNIbv3xHW4FlI5r7DCf6/QeCGz96r/JKvsIqZBB9vXBzh
	69HbzHf22JYU0J5Cd61EpCN7s7zxbcN4867qNGpOKBRa1MpPGTjw5SSCNSOvk=
X-Received: by 2002:a17:902:e882:b0:2f4:2a5:ddb2 with SMTP id d9443c01a7336-2f4a970c92fmr14265ad.60.1797051337035;
        Fri, 11 Dec 2026 20:55:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:36 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 01/10] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Fri, 11 Dec 2026 20:55:18 -0800
Message-ID: <20261212045527.1437149-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205538_010131_C7F6C403 
X-CRM114-Status: GOOD (  11.93  )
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
frames without a station for reordering. Clear status->wcid for them
explicitly: on PCIe, mt76_dma_rx_process() stores the DMA descriptor
info at the start of skb->cb, where status->wcid lives.

On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
interface with "flags fcsfail" made the AP lose 3.3% of the pings from
the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
3.3% of the UDP packets were lost, and none with this, while the monitor
still received about 3000 frames with the bad-FCS flag in every run.

Fixes: aee5b8cf2477 ("mt76: implement A-MPDU rx reordering in the driver code")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 158aa356b710..619b9afd160b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,9 +809,20 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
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
+	 * status->wcid must still be cleared: on PCIe, the start of skb->cb
+	 * holds the DMA descriptor info that mt76_dma_rx_process() put there.
+	 */
+	status->wcid = NULL;
+	if (!(rxinfo & MT_RXINFO_CRCERR)) {
+		wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
+		sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
+		status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	}
 
 	len = FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
 	pn_len = FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
@@ -847,7 +858,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 
 	mt76x02_remove_hdr_pad(skb, pad_len);
 
-	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
+	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
+	    status->wcid)
 		status->aggr = true;
 
 	if (rxinfo & MT_RXINFO_AMPDU) {
-- 
2.56.1


