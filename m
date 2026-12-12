Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAA5606A31D
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 04:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CPHR1U01;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLPjJEkC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=; b=CPHR1U01R2bnCQ
	OPoiYhPk6p50v/+tA7iCkRUk8Rn3/nFJAcDR4b5tdZRKQMI22KFreY1RawJEjDIxK3XrImNEIuxys
	w1q0N04nFCpajZUIBVBobHH51tFU6j6h0zGwAYaEQuSqgQvEnNYNeZ8wEfBGPFpQMb2qvKERX8t4X
	2MvKycvKmQ102UrMeKg1VStVEowNKsCG44wvkORpNkOH2m0xXYdO51QDTYI0B1JBqqxFmAOgo+0Zm
	2ed7hjc7rEruiGETDJL8+q6ipHWywoC2uKfVEAjSp+VH1pXlE7IJiZMjCvh8OaeAiE7xNIkH//1L/
	7oOkMrIesKP1IsuSHTOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9L-00000002Vm1-19bD;
	Sat, 12 Dec 2026 04:55:59 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF96-00000002VYU-1sIk
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:45 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f04e3bf46dso13532585ad.2
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 20:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051344; x=1797656144; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=FLPjJEkC6FmTLigGUI71I5u0DGSuU6fdLNdoMjWZWZP485BBXuVqIS/TC+vRhgGWDy
         jFj728Mzy9OGIbAAVUda74I+Vo40W7bdqEuBFn/9TUjrZEON8TlCljQJ60zAyEIlr2dm
         dFuAgz+/YVZuVcVSSgEtgzBsE5ly8dDs3QnvwiniJ22MaWUj143kXwkMxdFaUqzB3bpO
         HqnKcBvD/EG2A4YUV7hoHnItos1WKcHnYIeCbLEVhxagZNeqELpd7SWtK89l4pOMThOA
         RtBjnCRCGB0/qOBLMGfDSLiaSS3VkPRD/PGMMYSg17tYc3zaDmqlJuCC6UF34JFzTXQ4
         Ay2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051344; x=1797656144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=bG2QlRAQP96vW+ONkKCBLv5J/5g/sgOHGBdAQJIiSv33xc+RWLD1vrvI0c+JhQH42w
         fW0qU5VaMsHsdUskMoSjSP582LPaW5topz/7XYcKw00ztHLn9wa7MIujGPGrrdxlzvm+
         DoiHnXSTXGPKiCjwvbCZNt+SowDRyEl01IJgY4duccrqKFhPfTUfT8mGwCe8/REMePRX
         jeraTNNF36VnBRHlx8V5O6EC072UxkggntaGMZWJoAeUPifAJbZqd9mLQA2ErcN35R3r
         sJEzKusEGwJHVVhQIF04TOgx8ykCHaeLbhTDV3VkZcrlrsAPXYtPss2HTWnlmiFc9BCH
         6HKg==
X-Forwarded-Encrypted: i=1; AL+hErHCd3eUMjPnUwxXlGvIT/ByEz8TuYtxXSuRQswB8Eaup+YJ3qnOpJ1CD/gXi199CiJ8LjrrzD5lcz/JsGZqEQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHmhPV1mVhZ8cRP9IkF9brfwDKUg9c1k1qEnlqU0qUd2zFJ6Xol
	CpfQJDirnsOmQJOLRzNZi74rm07T/tiD2h/v58AFO1URXBRnNab7I2BT
X-Gm-Gg: AZFdTZfzYR9ZStwijcXazreGF70mMKI85jZ1SUbhHjN+mA/QtjwO1BW2WA+HOC9z4cX
	cEEcNGaLfhwVxRPycljGsdjjnbirNOhfjslkmbDEwpQ0Qjb5b3ppnacv8QvUuCDUlf53S2glpqt
	ZG2mnWSqQ3LO9omDo8ZVcF3eFDPEe4ZJ3FRBz9oARyT+vaXVezTofSH5SRtqkWSNfviqEOoyqvi
	xUhYukt+L2t66/dNCjMNqLD9/YZQwq+HQd3f4OHAeqF34a3AMCbrHyPtYKML98gMM/AU6mSw8Ed
	XonRyXF4gPA7WalLnKQ7u1NItZaDgJ5jfxdUKeLem/AVDrpjOQ6Tn8oq2i0ngmUDuWeYyYLgLUB
	bCRURRkELgfJMjHATEHw2WX6LaGccbzfQZs1N4jcfk/aSuKTv5xuI6l5ikUJq4ACS1Es3bN4nQl
	ORQKQhW3Cv6VL+AQx+oWVkNxX5ASHPgPjvcoJ9KfW5GgnyqUjQpiQNPr6hkRnycdybRD5KFwa59
	tc6+na+G7of62Mk9W4wyVWTDhJxTK3gkapZqq+aA5h+kkuf/cLbtF6N0+LPXjPYfkLSJp6SZkaK
	6e7iNq8e0UbREN3TO3wpkTDmb5n8ItQHgJ+BEnysdr5ljS08qX0B5gDq3q0xZK0KAsv2Sd+dun2
	Jw0psZmCb6ikFyZC+TtlQWRFSfIwxNqk+MgcR0d7dqLhPa3bfB36P20myOXPBQTuXdgGC3HNzLo
	s0jCvjQhY4EUJjkP8Og4DiC6i1s82YNH9y3H1onPwMbvjLbyAierhuj5+ooYM=
X-Received: by 2002:a17:903:18e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f47ba0da36mr47894035ad.56.1797051343812;
        Fri, 11 Dec 2026 20:55:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:43 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 06/10] wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in mac_stop
Date: Fri, 11 Dec 2026 20:55:23 -0800
Message-ID: <20261212045527.1437149-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205544_483328_450B94CD 
X-CRM114-Status: GOOD (  13.86  )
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


