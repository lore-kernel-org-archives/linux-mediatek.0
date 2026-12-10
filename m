Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6474E606A33C
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 00:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tGxPKN36;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3syEWDS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=; b=tGxPKN36vJoVEf
	NQhpKR4pwetF8+SBML3t8VSYaizxvrk5B/y1MPAeFeDdUWRZpwQY+wlXAx+VlqE76SWWMIRlZDEYx
	t2o0T15TY30Jr4lqFULUksX7+nHlzNBitu599no5X/LYa9aLfRy2Er5laNaF0yXFaj7giDengY1Np
	R8Hxy8uAa3BhlWAcD6eWeOsuS9PGMN4+9ulLH5qyvFiCUSIr6wfqirJAIAsUvjsnUYXtCX/o152wo
	QgkUtmA6ChntVKNTFacX1ILVvqmagoxwmoD3XqHJC4uqmxNy4Z9C5bdfa84MD527wz6kHYatxhIFD
	cTwOWygs7xBDtMq4ceyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqL-0000000DV1X-0TBG;
	Thu, 10 Dec 2026 00:17:05 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq5-0000000DUiV-03nQ
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:50 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b546061d58so2947016c88.1
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 16:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861808; x=1797466608; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=E3syEWDSOBBaDE96wTFiyDcuJLUcENMtACRr6phhHpIZAp/JN5KhAbWkGemcwmNrOv
         NOjJv1BarxzBd5OuPD6QMGXCRyxJaK1B3DNhclhdbZi6nFaSkWBhOUmqa0cIxJg+cA8Q
         DDzW3XpGN9VJHKZlqRP0SJwrUJCgMVtCgNI3bQs3hzozhciu+T4GilTS3i8KxzigEMhX
         bV+9gIEK0ZNo6vkXwuQLOcG4sQG6kWnHoMU+C8KxEp7plvH9XGL2T+q5lTuRbtN6F3Xd
         TFJ6AlL8G4641L8oGUOmH5Fe8qfOo06asNxkngRezXP7K9qiRbfAwtrbad25sk+mVQyC
         ebOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861808; x=1797466608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=Srj7jPG3oTui3WzBXetN5UO/R7s3pZ6SqlZkVOZu26Rftg7Ol1ML21sWSE6l62adxD
         EbOmJRnt0bLXxdskLGxaH4E6OCMJPdSkmmC+muwK8AjV3WTHU+ThpDlGQKBwA+5IlqNF
         Dlo2orw/n3t5Ep0y5vepYQiaP+RsfW2KEYk00EsgwMO104nYf8er2+Ttn4O5lec7vjzx
         3m+jrSPoM0TqalbKf51l7NRlNl6WuGsbf33kNC2VCCIkKV8ccGoE0Cc0LSJgAaQcQGXH
         L4eDkYCGwa/KMRiJYOTaa/+OBukJt7KYHHFU9J5MEgkxw1ZSyTACGAFDrEumVHEirp2l
         ZNrg==
X-Forwarded-Encrypted: i=1; AL+hErE8GMuQCYSVqEUq4UZEFGzaDVC4t2/8c1vT+CCUgX9WX83Q1AER/dDTfpAuCy9rcaQeu988FQlFutn07vtUJg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8rpZCnl5ZGFHCxfyWKWZWYmyoPq9J1PT9mVolj7MjaixQlaE0K
	N3GPTiJUcaxGpsSWj2/W4YZTrKaXYl4a/HmeMLlC5bvWoYz1Ytd/rGov
X-Gm-Gg: AZFdTZcFGVHRFdvgsKOG2htL1jzssokvlIvNubjhZv6TWuy9Fp3wkj7JVVsOV26z2lg
	1ilVcZ7CNwlzLfS4/F4IYOu3jLYYvF+yHpkbguiMG8y8+qG1b2C6bmzxPnGTaAWdg5zwCfhBDWR
	yTkp/UIZ1tDeUNAcCtRfYPgmvEMVKvbAXJCM4aNmzj9xVSzgFkPbqzjBt36ceqWRmsJGWtHRvM1
	ghvBFLVYecEzAuGvCdkyjb1OiAzsJ6LD0oIhpbU0EeoQnOz/M94I1kBNUpv/GXqDvrWo2GKinCD
	iNy0pWAcAZALdQanI5B9y8OVRzNRmeHLfVM/kHcgc/LqkCtAwE09itMxerzscpMzWKtHksIt1yk
	6ulVuKXV2roJISx3eYMI7yB9Mj8jx2UfVzNaBVtGy4Lddf8tWBEaE2F5n49W0rxgcxDhj3ryJh8
	Es0Xx3Hcx1c0PToDQ0feW7lepYlFe4oe9nECWK7u9WIi3P/FW2giuocd14BBhiBhkwTBjX/qc0c
	KXKMfaOWgf48pPcdpscV0YwtIa7ipqv7+tkMTmVzmvZyZT2AqX5mcmmRS4kdP7ACDwygpZn3sx0
	fhrfvh/Wk/mKl8DDEEOWLqW93VPksv5JAt2Z14jg4pm8/Hf/9Yaa58kU3NDAg8FXi9LE+CwJaPu
	0aC63UMPZ6/Fj8sCZiF5sydUQNTwNajqLxZQiNqVmIGOeP/b3BJLlZOvBX0pKPPNyQ4JoybeGFF
	VqPw==
X-Received: by 2002:a05:701a:cc90:10b0:196:e254:db24 with SMTP id a92af1059eb24-1b5fe85bdfcmr3607547c88.21.1796861807880;
        Wed, 09 Dec 2026 16:16:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:47 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 6/9] wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in mac_stop
Date: Wed,  9 Dec 2026 16:16:16 -0800
Message-ID: <20261210001619.110708-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161649_069557_F85DE7E4 
X-CRM114-Status: GOOD (  13.75  )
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


