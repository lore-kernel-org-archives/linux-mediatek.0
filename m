Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF86606A321
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 01:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k7d9B4Gv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HweV3JLo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=; b=k7d9B4GvjV5IXNs1azg+nP0rgQ
	ZRyujSfF7+QNBuT3lQl6wTwMK7GHIVUqHUx4lmcJF4Utto4/gxi7BnVrzMPpS/g9BuYpSmPbbUYkf
	GMMKItaiBLDa0i/yxqpwBPrpW38B9U9C9OYKa0FKArbxVqVyDSsopAhvf1Njz+8sqKcUKRfWJdc3K
	mr0bGUZ4i8QWYckK5U7HXjOvvaBBYXdY5byeT02AB6t5nIdgBTIhaWLikt6eD4J9AbnFPpCMvHT1m
	VOGj9u41VB0JYpn91JBNTHX5LfmVr3r0PNWrqDHoUeE7aN5rcJBgwbSfbVRU+xwOEDxtzGaH+WKrb
	kkQXPUkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0BF-0000000FTPH-2SQB;
	Thu, 17 Dec 2026 01:21:13 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0BC-0000000FTNn-13EN
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 01:21:11 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 006d021491bc7-71baaabbbb1so70030eaf.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 17:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470469; x=1798075269; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
        b=HweV3JLo9cNZ0rRxCPzTHvPVdbQtOmB7PMvX65q9XE/Y+Gp9W+gYvQEt09vvf1jBgk
         2L94Hg3xB4S8b+Sn+bX3QrbLMiBg2mm0GOe6Dm2GNWTzGDx8r+74XtGdsQ0CToX8ZX1c
         nOCz0un2FTIW0HQvHQvo4TzIemiwsnilrl09NvhmC2g+EnDJ2SkNAEhlNsb0QutmQ2f8
         gaKMBkhzyYcNKeVUAHBvcH/op1xr6H+jAh1PB2/NjvfZ9k8BGQOga7PlZnm3XzZx3xi8
         01BY6BY93hMWm6yp+zGEvzO5eN/M1Lu6fe4pnyUpkFdVipt5k4gYmkLNafNut40M2lex
         MIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470469; x=1798075269;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
        b=iOnAN3luxJviFXCPunJIcMPqEB1iuW628qrBBZc+UWoDJKsJ8BE26C5jmIjQHSNWdC
         cCrr7T4ox3YUKRZtsPcTAqHF97u2puz+CfORmiiisMLO/4viYnRX78OjBKJjdDmtismp
         f5oSBkj+r8G+IWtVNZVFwWEnSBSD1ocdTPpp81j7X+3K9bntw4NWIZrcv/T3F/w7F8mX
         pyd7dllqUzHVqhmRCrPyc1WaYybrLjll0ORUUsbRQgMlQR+KHPbXo9Xiz9TzbU4gpE1z
         Ah3tXpz5oHwFxKbj04/ohMF1Sgexf3ZyuYRMM8ais0+k+gdTfjqrmoI5mR8HFdjFWcfh
         v0sA==
X-Forwarded-Encrypted: i=1; AL+hErFNitlAM8E+9dl22z9A2KajbTQ8OgEiWtu3Rr48K1tB4HSZaGNsFCKvZ8ZJsIGYe+gj4ke7Y4rKjOsMc8XwSA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHvtpCKyB5RyyKTNoMfyS57PlDClqVLPBrwAKUGftY9Qp7kJ1/A
	PJh4MPs8k5CWIuCm8tOMPhq1cb79Pw01RRq8g997idGnIP8mMVfnDjuv8xJv7qQBvN4=
X-Gm-Gg: AZFdTZfDG6jB7Ng/eJG0EQglJWARgqHm5+1no8J7dIF9alK8Ge2ckVXkURITtZFyJKs
	+EJAnNR6aySVldqK9V5Zcqy/owOd0cr/MbFS4DIMJtscW7qmOhZASa3rN5euPEq+Zs8FLm+WsGG
	UNqRX9oj+gkUTqbMaWUI3ifcF+YeMv1H41dGatisJD/KgJlSYLeA+LTSc+QCQna6NzfJUVFC0Fq
	jsfAAJJ/4fZK02ZUgpiZxK5+oBb1SoGPlFhUXUASN2g0G29hSGP5YYm0WChC9/ghUA8Qrb/gmGM
	we2x3ZzyyUmUAiRl0KtfFK/Kupmk+FkmFaKSjshxASdDs47JoiNx5V1XUXdJ2KFYz7Mq+B8ZyPO
	L9HX0xiYMMkA8IbB8CIkOE5eZZz+w59lp72IEklWiyQy7+qPgCqTXpkYdOaFyjpbnZYiXLQSuu/
	bAhERcKGCmOc6vCR9fuwTGbyombjRMoTOfIbHEHVxDB7AsPG8X/UjrjpZrGuWXjkCPVl8QPWz/A
	Czj9r8qk4mPgSAkfGiMfauiIjPy4hsGySXZ1yfJgo97uVRLtYlb1XQhrhObkOOj+bst899soOBi
	CVwAbFcCNkLBKTfB7JRKwqu120eEk7tGoPOSuHgCt9D2nA==
X-Received: by 2002:a05:6820:824:b0:719:1803:3134 with SMTP id 006d021491bc7-725d55312a0mr312076eaf.17.1797470468985;
        Wed, 16 Dec 2026 17:21:08 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a9568sm7073086a34.16.2026.12.16.17.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:21:08 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Wed, 16 Dec 2026 19:21:04 -0600
Subject: [PATCH] wifi: mt76: mt7615: don't update the regulatory domain
 while stopped
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-rbrue-sheldon-upstreaming-mt7615-regd-suspend-v1-1-8d3cf7622224@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBuwSjvsVcY+qo01MGtJ7BiId
 x/sXeBdoCRMCsFcIPRh5aNAMLYzsGyxZEJOEAwM/eCt7R3KLI1QN3qno2CregrFnUvG/Xx461A
 oJ9SmlUrC2bk4jtPkF7tCZ6AKrfz9f8/Xff8ARB4TQH8AAAA=
X-Change-ID: 20261105-rbrue-sheldon-upstreaming-mt7615-regd-suspend-b55a33996c1f
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Xiong Huang <xiong.huang@mediatek.com>
Cc: Ming Yen Hsieh <mingyen.hsieh@mediatek.com>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797470467; l=2942;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=+eJ9SMyOt2NH/gdN/a0Wrwm1pBMSIst3+Q8C1ADNOts=;
 b=Lalq599LDERebkb3IAF4k19oMC0f39qYbQEpSWx+X8hp3ENTKAG5GlvmPYbiljYxG2rYnF6O0
 E5XSWwytLjUBBKqZk4DOLzMXOdOn42WIp2CYV/ErwouDQhQDHhuGw2j
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_172110_305010_1B4E3EC2 
X-CRM114-Status: GOOD (  10.92  )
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

On system suspend, cfg80211 can call mt7615_regd_notifier() after the
bus suspend (mt7663s_suspend() on SDIO) has put the firmware into HIF
suspend. The PSE barrier read after the first rate power batch then
never gets an answer, and resume waits on the MCU mutex until the 20
second MCU timeout. Skip the commands while the phy isn't running, and
send them from mt7615_resume() as mt7615_start() already does.

Fixes: 14a7ba034fcd ("wifi: mt76: mt792x: add PSE handling barrier for the large MCU cmd")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Tested on an MT7663 SDIO module (Fire TV Stick 3rd gen; v7.4-rc7 plus
the stick's platform patches and our other, unsent mt7663s suspend
fixes), Wi-Fi connected. With WoWLAN off and without this patch,
mt7663s's resume was still blocked when the 15 s watchdog fired, in 2 of
2 pm_test=devices cycles; with it, 3 of 3 resumed at once. 4 of 4 WoWLAN
wakes still work, and a trace of one showed both commands sent from
mt7615_resume() and answered. mt7921 avoids the same race since
d0a2bc5fe712.

This patch was developed with the help of an LLM coding assistant.
---
 drivers/net/wireless/mediatek/mt76/mt7615/init.c | 5 +++++
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/init.c b/drivers/net/wireless/mediatek/mt76/mt7615/init.c
index e6685c51fa6e..9e47d09002fc 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/init.c
@@ -350,6 +350,10 @@ mt7615_regd_notifier(struct wiphy *wiphy,
 
 	mt7615_mutex_acquire(dev);
 
+	/* the firmware may be suspended; start and resume send it again */
+	if (!test_bit(MT76_STATE_RUNNING, &mphy->state))
+		goto out;
+
 	if (chandef->chan->flags & IEEE80211_CHAN_RADAR)
 		mt7615_dfs_init_radar_detector(phy);
 
@@ -358,6 +362,7 @@ mt7615_regd_notifier(struct wiphy *wiphy,
 		mt76_connac_mcu_set_rate_txpower(mphy);
 	}
 
+out:
 	mt7615_mutex_release(dev);
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..9c8b75ca1de2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1334,6 +1334,11 @@ static int mt7615_resume(struct ieee80211_hw *hw)
 					    mt76_connac_mcu_set_suspend_iter,
 					    phy->mt76);
 
+	if (mt7615_firmware_offload(dev)) {
+		mt76_connac_mcu_set_channel_domain(phy->mt76);
+		mt76_connac_mcu_set_rate_txpower(phy->mt76);
+	}
+
 	timeout = mt7615_get_macwork_timeout(dev);
 	ieee80211_queue_delayed_work(hw, &phy->mt76->mac_work, timeout);
 

---
base-commit: 54916b1cd6f675f1161025f314e1323a36ff40da
change-id: 20261105-rbrue-sheldon-upstreaming-mt7615-regd-suspend-b55a33996c1f

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>


