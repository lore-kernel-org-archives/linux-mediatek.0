Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EF6606A6B6
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ueFO+o2S;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ywaYqpRx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=; b=ueFO+o2SGSTXMi
	O7OLgGcEvNuw5yHn1zKaWIJjH/dmK8q3vdQPj+jR7iLQ3HzjSWydAZoS64yPU1wpVFq7EF/5im1MX
	wmgGcQO/mWi1IQ5crx5QtXotHJhec0ZRgFzASdz2xU9WZmgRE1+CDaFJnHEwlLjqc43mrPrxdOzFj
	LjRl30/zxw0xNgo6Zkj53pgGYV25KjRW8XBY0j008S7vr7PS4Ca4+uREwTANOgcZ2AMJcJIliJamH
	PBXnyJs0dUd9zAgk/btcezeYMUdB9NSgpVDp9DCplN2y3SnLH4qdqoqUmWoVwGrP92VQnftMxd9Hi
	sZOhwBHTNWe707Kd/+NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4c-0000000Gxjp-3XJl;
	Fri, 11 Dec 2026 01:05:22 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4Z-0000000GxcK-0bUJ
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:20 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so331407a12.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951118; x=1797555918; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=ywaYqpRxj596g7h5mMKPyz5As55mi+2aaabJIKjknQR/g9PnWBQXXFsI5AJhEjoA+X
         UPIWsxWuuXi1g9CYQTcjB+5jcPVBWQWk56K2TKnSBrsMyVTKiEwuTRTdDW+iPxWev7QQ
         /fLrrFLWkgOGEWe3e6qiAB6tMM5A0h3nlXa9HgeUblfiRUVK3qkJLLY4eVp2EpLe87ld
         exDINIHdo+xhmu2p0QOAvidM7k+YDDo0l0f7i5UekE5kOmsBNs48nBM3sHIn5wBp2KFM
         Lu6jKjK4orMn1PwLpVycnArtjQIdYIOqMqGoVo2eAwfwzTbldOT/mAUMFpCCEbsaMPj9
         3f5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951118; x=1797555918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=StX3qLNBXBQ2/RofJSzIEO/C37lDje2BGrblcuDfPQ+CHlDjpBBIifNOJtkdcXjcFe
         b1cYxRCQgV0vxBOkuBgRT4tNgbvP8OJX8KxfPS5rQG0j+wHPmQ2SccZXblC3FMVgTkHu
         o7aYC68kOjqsOPg2ev77E4GE9BY8XNkeeZxbO+zFuaDvb4kZWzpGifmH6VyxtqNAc64b
         Agq88S399RJKPyNvY7jsj7rloJSoWjhU1fPq9p3h331ifTbhtlSgdHAA9gqT+KAVbaav
         dYVOzphLrHG6XdQZgS+8MIUB+8gCxg7s3qDYyTNRwvYnHY6tNf7Ih11eKsWmD780uBPN
         ZtKw==
X-Forwarded-Encrypted: i=1; AL+hErHlYwrBC+/CXoMcBJHDOc/jW3FxvlPzsUpBA7sP9MUkBklvH5RfGRc4Ec18048fTU7UaP/HSdacluKqMTlWtQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z871AWBQbG9kl8ITyXL2G4BLi6qjWOj0cm6MDw8+yvTWUvppjtj
	DXSJQ0aMIgWGs5B/CLrHoPIvEus74Bi73auTUfdYvOvhQWSvCRGqbhLd
X-Gm-Gg: AZFdTZfldPzg1Z8tpDNlLJDr/z+2w/BqKkTYtPyRqvc25IHAdBEHlSsQTo7Y625MX0Y
	Xqh/Qhf8aNjZiASyQ1UdoF4rwqiWBr9spEebznCFwnael9+VXE4F0DojHT2T+e7Sa2hmY7jU8bm
	Jwhj+gXijCTOI8qTYciKvo7aSnrDuOHfFZoklt21e4/KwsitN6HYGhSYdYnauAlstEdvACemUU5
	E+pS7Vj992k2dI89oo8LzTsN33s42mXSsO8y6RB9qaaHzsYK0803irXue11sw6gQ/PNAQy8TtQT
	Li8tmFFuSLJOL0/amG1I0XFcU2JLoGYkXFIDrvYl3413TFIbCYnJQS/bOD9OuMqlvTld9bhpEP+
	dbYypVx+DqcznOWR/oco6cLv5OE7QayLgOWRwKiFCNH9THyzwKZNKZLDm277XfFdwsy5zrDCHno
	tH4vyFwv/cicr2v3XnrhRAldy57j62zicTsGxa1OCgS+sVqRE2xnp/MG7wWMFozHAUSZ9KRE6gH
	qjjIuQPCrxPvbFDlsajVNoXeCvCQxbvgAuGk4AOwhOjVihBU/ILHOEWB4CSPoIXGmSFSXmwc2Go
	Jg4lCH6J6tbzkseS4kUtuIN5RQ4dxDa59HoLsABvUUPpkWNEcjcdmZ3nu2cWcIL2IDkQaP//mWe
	A1AbqxkHo2X+m4v+lWT0SfKL4ww0JZN2NJA5v1LMGp9SII/BqOZ5PC6MZ7z3ofMZ2Ba7QToBabE
	4GY/BPuYN40342ZCO1yf9J5yCDi+SIsPftqAlWog==
X-Received: by 2002:a05:6a20:c905:b0:400:a999:d213 with SMTP id adf61e73a8af0-41f3138646emr1093919637.23.1796951118005;
        Thu, 10 Dec 2026 17:05:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:17 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 5/8] wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in mac_stop
Date: Thu, 10 Dec 2026 17:05:02 -0800
Message-ID: <20261211010505.625785-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170519_195625_78300E82 
X-CRM114-Status: GOOD (  14.16  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt76x2u_mac_stop() disables TX and RX and then waits for the RX page
counts to clear, reading 0x0430, 0x0a30 and 0x0a34 every 50 ms for up to
200 rounds. It checks every bit of 0x0a30 and 0x0a34, but the TX page
counts checked just above live there too (0x0a30 bits 7:0, 0x0a34 bits
31:24 and 15:8, as in the vendor driver). TX is already disabled at this
point, so TX pages still queued never drain, and the loop then always
runs to its limit: 10 seconds with the MAC stopped. A reporter's
MT7612U read 0x0a30 = 0x37 throughout, and stalled for about 14 seconds
after every off-channel scan, as the channel calibration that follows a
scan calls mt76x2u_mac_stop().

Leave the TX counts out of the RX check. Also poll every 1-2 ms instead
of every 50 ms: the loop still needs 11 clean reads before it gives up
waiting, which took at least 550 ms even when nothing was queued, and
the limit drops to well under a second if a count never clears.

On an MT7612U whose counts clear, mt76x2u_mac_stop() now takes 250-290
ms instead of 715 ms. That card never left TX pages behind, so the
masking was not tested against a stuck count.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
index d0cb511ac6a2..740af3a1a834 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
@@ -147,14 +147,16 @@ int mt76x2u_mac_stop(struct mt76x02_dev *dev)
 		mt76_clear(dev, MT_BBP(CORE, 4), BIT(0));
 	}
 
-	/* page count on RxQ */
+	/* page count on RxQ, without the TxQ counts checked above: TX is
+	 * disabled by now, so TX pages left in the queue never drain.
+	 */
 	for (i = 0; i < 200; i++) {
 		if (!(mt76_rr(dev, 0x0430) & 0x00ff0000) &&
-		    !(mt76_rr(dev, 0x0a30) & 0xffffffff) &&
-		    !(mt76_rr(dev, 0x0a34) & 0xffffffff) &&
+		    !(mt76_rr(dev, 0x0a30) & 0xffffff00) &&
+		    !(mt76_rr(dev, 0x0a34) & 0x00ff00ff) &&
 		    ++count > 10)
 			break;
-		msleep(50);
+		usleep_range(1000, 2000);
 	}
 
 	if (!mt76_poll(dev, MT_MAC_STATUS, MT_MAC_STATUS_RX, 0, 2000))
-- 
2.56.1


