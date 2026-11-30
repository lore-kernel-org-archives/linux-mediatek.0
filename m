Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE34606A320
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 17:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z4Lb1Ain;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z01UqRyt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CFtAbBiCKf5vzzpTw9U/CWh4J5YFdfajGBX/BYMFpmI=; b=z4Lb1AinftcYKM
	bdb290n+RykpH7SwQcamHE1wsAwctIv84Tt2Tm8EA/r8NQLMJmXYWrxC0SNpJ7bA5VKfDOfMFnyOp
	RHIzkh94Ef0HUW6l7VDB6xQh1jaWz3KQN7xlv0gNX9sxJbbqsAC95lbnesNjpkm/qWSqJPJrAcMF0
	nFiYgFDcBz5XaESuOdgmWrHkxlO3Iw7Tzgz7bjSvIedj3uPRV9TcBNKAWDNUvDiNiQEpGKWYv83s9
	ALx+YDlz2E3JkDi8pnoNi873Z7fDbbjPsUT0r+W30JyVrpsC+iQWXFBJifA3W/LkWkXm+NvB+2r7v
	AfmuJzNQx0TyeCGQSBYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5H0-00000005Tul-1bmg;
	Mon, 30 Nov 2026 17:34:42 +0000
Received: from mail-oo2-x02.google.com ([2607:f8b0:4864:31::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Ge-00000005Thb-1GSg
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 17:34:23 +0000
Received: by mail-oo2-x02.google.com with SMTP id 46e09a7af769-862a00144f1so2410001a34.0
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 09:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060059; x=1796664859; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CFtAbBiCKf5vzzpTw9U/CWh4J5YFdfajGBX/BYMFpmI=;
        b=z01UqRytds14SSzuNTEOf2LD2UfBMDt1HOMm2AoksJk8J50s5vDYsfdiIkWh5+wjTH
         XzS9ecwdm1/DjXicZ80KOR4MiIeCZVQvjLgMFB0yYGyTiueHahOPwjv+4FbebpJVkiBT
         Gypu3F82ij7IWWLpGNm5jbF+yfIE7ur/COErPJ7M3/FrgtOIpFeSdWlct6H6nlCupn3x
         qdxJLp/IoEAhzjC/2+sK2+EtsHf2jR7s3QyyfDTrBcMJOtplDtu+RKsdaS8pF/gLA06W
         dueffS/tUxfCEFfCwdF3GiRVl4KsZ2uDymvj7kvO9lNIFFQTQvvmijnlvthJI+Eqsako
         fFaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060059; x=1796664859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CFtAbBiCKf5vzzpTw9U/CWh4J5YFdfajGBX/BYMFpmI=;
        b=Wa0I+CKHDARpdvvGhr6k+yQ16eJyjvm1r6CWJZnEghv28WTPhxRLku8Kd4sDhZkoX7
         wiwGUxCiOJFZM9mJMq+2+o8/t78B8MmJIbmxopCmrvJyWMc+FSjz41B3xRoT0Jdp7XW/
         OgIbRvB7/WbXFZWrsiDf68tRDmMoE31gbFKXIwWtxjrKLU5m5kM2cuGli6DXuNkURcnu
         JFtYrNsvrBttl8Wx52aKjz12iIxoVo9JP4WxI6+7lq90A9hKnPOda/HsqYp7cvp75HhM
         anQjJC4P3+rocw0nzwAWtfyxUrIMnt3clX2uA1LnerLBeCIAfPTJt4kejQYSdhuDhPK7
         muJQ==
X-Forwarded-Encrypted: i=1; AL+hErH+O7VXSShS8ddKsdYH5hOqYYUKGyz67meQqkSNBDvabYsU7XI6f5QTP+xUYiFrg7v54QPxl7/rajCkfWPA3A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+HV29kXe0moPKi8DJZVTZqJuYD2S6fCpwsgLU/hoHrxYZ2iK/t
	xBhteTfroM3/9grtFDhT9y1td5L+MYBRM+9j/+NpToKI6sysKJZ8zrLI
X-Gm-Gg: AZFdTZcK0rJL25cX2cgVXB9QtEOhk2TqBEE8QI05vktNgtrMj2u7i4MCxjzVZdYL35k
	UKE1mKCc8zyCKYO482pI7rLEwWFAfSG2rxwZaBJhEZ+QKHNqVZGGu5eHzAv1FDvccJxSL3lfjaf
	TMAdeVkW95vBXXBHuanfl+Qh1RE/RHnrLftg3KRWPzM/5cidi+2V9IWmBBzeaiB11xTVHh7Y3ky
	LouaX1Rtm1Q4jnJVYee1ZdJAPeT8qw+c6BtGeTLYzj1qYQCfZYVzyuE4bGW6t4XfOgg+EjXISeG
	qb4gzkArkt3iq+MlACFs51L3ImVhWccPVLoC8NIBnGCpzPPxpXomyXCky6W5eQrtnimLXX9fVVm
	ih/Gl2kyy/6a4hWdBQaLU3ZiZcJuFMO/P0ND7ls7veT526VcU3Xc6Nkc7mAzahA2QD7MigEuOXs
	lYRFVWYf6Nxj6RpV+c5hVX08XOfR0RsNs9YBN5/AxXzBLZ1L6OgDIEEjtwYdHls7M7BWyYNPZ1l
	QsE89vX9yQc3DKknMJ/DXai2uj+yZQ/rTL7tV0CQDaxQxleNurkMuzz4k3a+iR5SgBiIS5JDGgD
	JamDZrP7KrZcZBwHfOrlUXjVKT07+oWwcThpSO3MU9DDX5x9HhWh6wqAQUo6+G8KcVSfukXtHpQ
	C7ehxlAriUqdCmq4JsII=
X-Received: by 2002:a05:6830:44a7:b0:845:8d86:9f7f with SMTP id 46e09a7af769-86315622239mr35669013a34.8.1796060059168;
        Mon, 30 Nov 2026 09:34:19 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:18 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:13 -0600
Subject: [PATCH 1/4] wifi: mt76: mt7615: count beaconing interfaces again
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-1-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=3523;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=vEfV8jYCfFc9oBilrGG3/rdMQR6LCyEizqvSS/796xQ=;
 b=ImIFuR0BIgCKo38hloICDhBYkAk51zVMrQTuE7CgVpzVnNnpKznI8EPc2WsRpUJQcqDRdQ2Ox
 jrlfymuDNgLBSvO1WFw+IJ/HOK3ji9VOC4kQ/p5fJzRPEuUJvL7FGIx
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_093421_854568_353EEB64 
X-CRM114-Status: GOOD (  13.19  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy->n_beacon_vif is meant to count the AP, mesh and IBSS interfaces.
When a station associates, mt7615_mac_set_beacon_filter() leaves the
firmware's BSS power save and the other-BSS beacon drop in MT_WF_RFCR
off if one is up, and debugfs refuses to enable runtime PM while one is.
It was counted in mt7615_mac_set_beacon_filter(), called from
add/remove_interface, until commit 4bec61d9fb96 ("mt76: mt7663: fix when
beacon filter is being applied") moved that call to BSS_CHANGED_ASSOC,
which only station interfaces get. The count has stayed 0 since: with an
AP up, debugfs turns runtime PM on and off freely (seen on an mt7663s
with a NetworkManager hotspot).

Count the beaconing interfaces in add/remove_interface again, without
the beacon filter MCU command that commit moved away, and clear the
beacon drop when one comes up. A station that is already associated
keeps its power save settings until it reassociates.

Fixes: 4bec61d9fb96 ("mt76: mt7663: fix when beacon filter is being applied")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c  | 15 ---------------
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 24 ++++++++++++++++++++++++
 2 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
index aad232c5a6fa..3d7128cdca8b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
@@ -2273,21 +2273,6 @@ int mt7615_mac_set_beacon_filter(struct mt7615_phy *phy,
 	if (!mt7615_firmware_offload(dev))
 		return -EOPNOTSUPP;
 
-	switch (vif->type) {
-	case NL80211_IFTYPE_MONITOR:
-		return 0;
-	case NL80211_IFTYPE_MESH_POINT:
-	case NL80211_IFTYPE_ADHOC:
-	case NL80211_IFTYPE_AP:
-		if (enable)
-			phy->n_beacon_vif++;
-		else
-			phy->n_beacon_vif--;
-		fallthrough;
-	default:
-		break;
-	}
-
 	err = mt7615_mcu_set_bss_pm(dev, vif, !phy->n_beacon_vif);
 	if (err)
 		return err;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index 175e847f49ef..a7ffb3af9b9a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -176,6 +176,18 @@ static int get_omac_idx(enum nl80211_iftype type, u64 mask)
 	return -1;
 }
 
+static bool mt7615_vif_sends_beacons(struct ieee80211_vif *vif)
+{
+	switch (vif->type) {
+	case NL80211_IFTYPE_AP:
+	case NL80211_IFTYPE_MESH_POINT:
+	case NL80211_IFTYPE_ADHOC:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static int mt7615_add_interface(struct ieee80211_hw *hw,
 				struct ieee80211_vif *vif)
 {
@@ -237,6 +249,15 @@ static int mt7615_add_interface(struct ieee80211_hw *hw,
 	}
 
 	ret = mt7615_mcu_add_dev_info(phy, vif, true);
+	if (ret)
+		goto out;
+
+	/* a beaconing vif wants other BSSs' beacons and no runtime PM */
+	if (mt7615_vif_sends_beacons(vif)) {
+		phy->n_beacon_vif++;
+		mt76_clear(dev, MT_WF_RFCR(ext_phy),
+			   MT_WF_RFCR_DROP_OTHER_BEACON);
+	}
 out:
 	mt7615_mutex_release(dev);
 
@@ -267,6 +288,9 @@ static void mt7615_remove_interface(struct ieee80211_hw *hw,
 
 	mt7615_mcu_add_dev_info(phy, vif, false);
 
+	if (mt7615_vif_sends_beacons(vif))
+		phy->n_beacon_vif--;
+
 	rcu_assign_pointer(dev->mt76.wcid[idx], NULL);
 
 	dev->mt76.vif_mask &= ~BIT_ULL(mvif->mt76.idx);

-- 
2.56.1


