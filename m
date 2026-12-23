Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B99606A334
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 16:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gHkmrFOU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoXb/+82
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kivHUf/vlA4l3ute5tJj3OaFK3wIyT+f85QVvdfSd70=; b=gHkmrFOUE+bXegL6aEZD6irIq5
	v8Xq+URBfuAwRaUE2nEeGjKG7B93hlNhAO81UHlzlmGyJoqyQLPoPentAA/y+YMyRgtGJ1itBXyYZ
	YFBJyBbQDgP8xFV1klylIHkz4ZK5pF2+JRu8blY9hGuD5IKHfTaoBtbRR9CRa3YwG55g8udBR4SfW
	cFIdhzp1DxGLadHS5mPc+CujIzREsLhU1u+BBdykMVtsJ91jpmKBlO3h7l99fCqvcaz25Wy5C6Tyn
	bzzVcS3ZCPS5bWe+KqzFh38YRZiMPOA1dwhz+GN8BI5PYbfpMUC7PuMT/aRDCiNjon0SpEmyeAMjZ
	jONsuZWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOo2-0000000DlKv-3gEl;
	Wed, 23 Dec 2026 16:03:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOnt-0000000DlH3-0i0Y;
	Wed, 23 Dec 2026 16:03:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D07B61912;
	Wed, 23 Dec 2026 16:03:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798041779;
	b=KR0Hqtr5bB/lg0zxA2iuBJcennI0jpbTELSwh020JW+gV1inIr7PbrJ2taeOrmcSkVko
	 GMRI6JBDAKARPegLKIDWXOUx7SIzYl0fm9omK0GLfhMGuSYLIXB4sWaRRrwa1Ty9zeowT
	 djLdGEDjvPjbe14mEKQYqew7ecYrOmzfnKB/Un0U6p8fIO8045UOSoML8SnAB3W5CJCqn
	 PPLs8VAmz62579d4hW4HVNdUMgeGh92LVTewhli9tTmvIAToqUXB/UNHnDRtdd4NcTRTQ
	 Cd5IJwPGtAugyDv035GumbMQZ9QogzlnHR/K6ArQQ91Mx2LFO5h09TI2LZXidsWXnrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798041779;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kivHUf/vlA4l3ute5tJj3OaFK3wIyT+f85QVvdfSd70=;
	b=bd6/MLGbgSZtTdP+mhbLbprzsFgLnW5O7zrnd1+GJNF4KK6EHEou2WT0DkEsRKJ+GK/n
	 3l7+mY87OLNnCNtZGAd2hk18SUj6VP+rIAdzrT5cKrEDeH0p6xNsitKc5ptae8dns0AAZ
	 Drf3Tt6taV1r047VX05ftR+pl9nzmjwGMqPhSXsRqVNYVj/BhBThSEgrnzWXhBt+TJyMr
	 mENymByW9ZomqMrx5QZcJgADnWPvWI93Ty1zj3r8X0OGuLaUQmzlmsUx6TjcWvLTwxB3g
	 a70+0JWsfq35ktnXe6BYBvDQ7nG9N8mC618gYeb+uJbhkGFaWJsGHfjcQlwhCDtpnEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6EAFE1F000DA;
	Wed, 23 Dec 2026 16:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041779;
	bh=kivHUf/vlA4l3ute5tJj3OaFK3wIyT+f85QVvdfSd70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FoXb/+82gu5Gar5FMvBHrlrSTld/7E+lKhIR9uAPyJ7z5Pvpigvue4WcfUzx7pvL+
	 9g67+B7lPASezsClx6qWGkOvcOwFl4rUGzfsREt6t6/bo4vyS5GvK9I1NzfE3AwUt5
	 MdIDtuSQGomV0aDyOJRIrRgYlOtEY3UifAt9mMxq8hpyh2K9znD1XlTIpUrRETLXWR
	 /Ss8eaLseLSgCPG0djJVtRC7UYhI1+Vhp+eI+uWK7yR2jTK9aeokBaEkn4VkRO8bDh
	 wsbR60jnZmPS3Gyjlt+KanhuI45Ke2ty6IjaBazAlX+qjDT6XENtcEin3CZ4NQjRSs
	 S+B8RGyikxJPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC41657012;
	Wed, 23 Dec 2026 16:02:58 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 00:02:56 +0800
Subject: [PATCH wireless-next v3 1/2] wifi: mt7601u: write
 MT_BEACON_TIME_CFG on TSF enable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-mt7601u-ap-mode-v3-1-85e71a813470@proton.me>
References: <20261224-mt7601u-ap-mode-v3-0-85e71a813470@proton.me>
In-Reply-To: <20261224-mt7601u-ap-mode-v3-0-85e71a813470@proton.me>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, 
 Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798041777; l=3094;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=HmXGkRAiMZcSbbNqoLVphIoSlGnISlM5y8X4/I/1kIU=;
 b=AG3oXhPEE/hGq+Sqf0Vn72HrrB7vLhiaA/umz9XrNYPk0LWju6Oy+egqMmjVB88bZfqcwwS5W
 K0EKDA4HbBpCLoK9RUQXnrXp48rZMn5vjGiu62DdawNo8ppW5lITa5v
X-Developer-Key: i=veltoscore@proton.me; a=ed25519;
 pk=eVwJgZqZkdElt45bqpJ//w9AtRhTrkiLwaeIzeV08QM=
X-Endpoint-Received: by B4 Relay for veltoscore@proton.me/20261208 with
 auth_id=1796
X-Original-From: Veltos-Core <veltoscore@proton.me>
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
Reply-To: veltoscore@proton.me
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Veltos-Core <veltoscore@proton.me>

When enabling the TSF timer in mt7601u_mac_config_tsf(), the updated
MT_BEACON_TIME_CFG value is computed in a local variable and never
written back to hardware.

Write the configured value to MT_BEACON_TIME_CFG and select STA
infrastructure sync mode (SYNC_MODE = 1) rather than free-running
AP mode (SYNC_MODE = 3) for the existing STA path.

Now that hardware writes actually take effect:
- Guard BSS_CHANGED_BEACON_INT on a non-zero BSSID and positive beacon
  interval so suspend/resume reconfiguration does not re-enable TSF on
  an unassociated STA interface immediately after BSS_CHANGED_BSSID
  disables it.
- Reject interval <= 0 on enable, clamp interval to the 16-bit 1/16 TU
  field limit (4095 TU) to avoid wraparound to zero, and skip writes on
  a failed (~0U) USB register read.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
 drivers/net/wireless/mediatek/mt7601u/mac.c  | 16 ++++++++++++++--
 drivers/net/wireless/mediatek/mt7601u/main.c |  4 +++-
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/mac.c b/drivers/net/wireless/mediatek/mt7601u/mac.c
index ca9cf628e..319c96446 100644
--- a/drivers/net/wireless/mediatek/mt7601u/mac.c
+++ b/drivers/net/wireless/mediatek/mt7601u/mac.c
@@ -266,7 +266,14 @@ void mt7601u_mac_set_short_preamble(struct mt7601u_dev *dev, bool short_preamb)
 
 void mt7601u_mac_config_tsf(struct mt7601u_dev *dev, bool enable, int interval)
 {
-	u32 val = mt7601u_rr(dev, MT_BEACON_TIME_CFG);
+	u32 val;
+
+	if (enable && interval <= 0)
+		return;
+
+	val = mt7601u_rr(dev, MT_BEACON_TIME_CFG);
+	if (val == ~0U)
+		return;
 
 	val &= ~(MT_BEACON_TIME_CFG_TIMER_EN |
 		 MT_BEACON_TIME_CFG_SYNC_MODE |
@@ -277,11 +284,16 @@ void mt7601u_mac_config_tsf(struct mt7601u_dev *dev, bool enable, int interval)
 		return;
 	}
 
+	interval = min_t(int, interval,
+			 FIELD_MAX(MT_BEACON_TIME_CFG_INTVAL) >> 4);
+
 	val &= ~MT_BEACON_TIME_CFG_INTVAL;
 	val |= FIELD_PREP(MT_BEACON_TIME_CFG_INTVAL, interval << 4) |
 		MT_BEACON_TIME_CFG_TIMER_EN |
-		MT_BEACON_TIME_CFG_SYNC_MODE |
+		FIELD_PREP(MT_BEACON_TIME_CFG_SYNC_MODE, 1) |
 		MT_BEACON_TIME_CFG_TBTT_EN;
+
+	mt7601u_wr(dev, MT_BEACON_TIME_CFG, val);
 }
 
 static void mt7601u_check_mac_err(struct mt7601u_dev *dev)
diff --git a/drivers/net/wireless/mediatek/mt7601u/main.c b/drivers/net/wireless/mediatek/mt7601u/main.c
index 05ba43e19..9e471f0a1 100644
--- a/drivers/net/wireless/mediatek/mt7601u/main.c
+++ b/drivers/net/wireless/mediatek/mt7601u/main.c
@@ -160,7 +160,9 @@ mt7601u_bss_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		mt7601u_wr(dev, MT_LG_FBK_CFG1, 0x00002100);
 	}
 
-	if (changed & BSS_CHANGED_BEACON_INT)
+	if (changed & BSS_CHANGED_BEACON_INT &&
+	    info->bssid && !is_zero_ether_addr(info->bssid) &&
+	    info->beacon_int > 0)
 		mt7601u_mac_config_tsf(dev, true, info->beacon_int);
 
 	if (changed & BSS_CHANGED_HT || changed & BSS_CHANGED_ERP_CTS_PROT)

-- 
2.56.1



