Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FBB606A32D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 09:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZMxoUQY;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=rc1AWq1z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lepG5VK2OeKuw1zQcdxiDuLnII5DO40iIM7BSn9lJUo=; b=rZMxoUQYo5iROnbcE5R/xK60fp
	0cWaDfybIIB41EqHi8ze9SaYdkNKe1wCxm7mfraFnwAWlYR4OcZ0zshvVL59p9UljpAxXhBuGQaqP
	WUNg5sYASEXx6Db5zYYpLErlWt5NPDgKNU7s4sHMgBvIUaIu6H0vj69VMWivZ8dn/Izl9SUqdckit
	Spf30vNT/vpSjTw380jEmukiH/xjoQ/BW14H8CgJoZPtuLT9RghEKCs5VGnaur1ElAB44IrPsx8if
	FQA57tpQVf0zF6MT0cEDPToaQFc9/DJnBODgHYxKMgpnTUAyFasEpmgRx1udavDp+kYVYVdyB56ph
	xo/2gYUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE3p-0000000BPAZ-2RQ3;
	Wed, 09 Dec 2026 09:34:05 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE3G-0000000BOxK-3vTw
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 09:33:34 +0000
X-UUID: 94d85b7ef3b311f1a170bf5142e12a73-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=lepG5VK2OeKuw1zQcdxiDuLnII5DO40iIM7BSn9lJUo=;
	b=rc1AWq1zwfXcc31w8ISBJdyDFix4ugpJHyGn1PppzVwb1DomWh8t19swhwRpWN3M9BuouF7iloQw5E2oJkFFrS821TW4PrE1GED1qlS6KqQ+aIZS1TmZbZHkjQVYrTDNAn8r2Wf/o5hebtQZF+nG9pJE8tGaZxOnCrCKzuezDVU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:311c10ba-f10e-4575-8b5d-8515534e7d6f,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:7e03723d-445d-4d69-be6d-7536d1272f7d,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 94d85b7ef3b311f1a170bf5142e12a73-20261209
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <eason.lai@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1774323652; Wed, 09 Dec 2026 02:33:24 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 17:33:21 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 17:33:22 +0800
From: Eason Lai <eason.lai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<kun.wu@mediatek.com>, <deren.wu@mediatek.com>, <sean.wang@mediatek.com>,
	<quan.zhou@mediatek.com>, <ryder.lee@mediatek.com>, <leon.yen@mediatek.com>,
	<litien.chang@mediatek.com>, <jb.tsai@mediatek.com>, <eason.lai@mediatek.com>
Subject: [PATCH v1] wifi: mac80211: end advertised TTLM when its expected duration elapses
Date: Wed, 9 Dec 2026 17:33:20 +0800
Message-ID: <20261209093320.981960-1-eason.lai@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_013331_522244_00366E5A 
X-CRM114-Status: GOOD (  17.01  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "eason.lai" <eason.lai@mediatek.com>

Per Wi-Fi 7 (IEEE 802.11be), an advertised TTLM takes effect at the
Mapping Switch Time and lasts for the Expected Duration, after which the
default mapping applies again.

Add a timer that ends the advertised TTLM at switch time plus expected
 duration and restores the default mapping if beacons missing.

Tested on an MTK STA against an AP sending advertised TTLM (1000 ms
switch time, 5000 ms expected duration): the default mapping is
restored in every round, including when no beacon without the TTLM
element is delivered.

Signed-off-by: eason.lai <eason.lai@mediatek.com>
---
 net/mac80211/ieee80211_i.h |  4 ++++
 net/mac80211/mlme.c        | 44 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)

diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index a74b1e711733..abb203f5e8c6 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -640,6 +640,10 @@ struct ieee80211_if_managed {
 
 	/* TID-to-link mapping support */
 	struct wiphy_hrtimer_work ttlm_work;
+	/* ends an advertised TTLM at switch time + expected duration, in case
+	 * the beacon announcing the default mapping is never received
+	 */
+	struct wiphy_hrtimer_work ttlm_end_work;
 	struct ieee80211_adv_ttlm_info ttlm_info;
 	struct wiphy_work teardown_ttlm_work;
 
diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
index 4ea214e25056..b03bc61938fa 100644
--- a/net/mac80211/mlme.c
+++ b/net/mac80211/mlme.c
@@ -4630,6 +4630,7 @@ void ieee80211_mgd_reset_ap_state(struct ieee80211_sub_if_data *sdata)
 
 	memset(&ifmgd->ttlm_info, 0, sizeof(ifmgd->ttlm_info));
 	wiphy_hrtimer_work_cancel(wiphy, &ifmgd->ttlm_work);
+	wiphy_hrtimer_work_cancel(wiphy, &ifmgd->ttlm_end_work);
 
 	memset(&sdata->vif.neg_ttlm, 0, sizeof(sdata->vif.neg_ttlm));
 	wiphy_delayed_work_cancel(wiphy, &ifmgd->neg_ttlm_timeout_work);
@@ -8071,6 +8072,45 @@ static void ieee80211_tid_to_link_map_work(struct wiphy *wiphy,
 
 	sdata->u.mgd.ttlm_info.active = true;
 	sdata->u.mgd.ttlm_info.switch_time = 0;
+
+	/* The mapping ends at switch time + expected duration. This work runs
+	 * IEEE80211_ADV_TTLM_SAFETY_BUFFER before the switch time, so add that
+	 * back, plus the same again as slack: ending late is harmless (a beacon
+	 * without the element still ends it earlier), ending early would leave
+	 * the AP's mapping and ours out of sync.
+	 */
+	if (sdata->u.mgd.ttlm_info.duration) {
+		u64 usec = ieee80211_tu_to_usec(sdata->u.mgd.ttlm_info.duration) +
+			   2 * IEEE80211_ADV_TTLM_SAFETY_BUFFER;
+
+		wiphy_hrtimer_work_queue(sdata->local->hw.wiphy,
+					 &sdata->u.mgd.ttlm_end_work,
+					 us_to_ktime(usec));
+	}
+}
+
+/* Expected duration of the advertised TTLM elapsed: go back to the default
+ * mapping (all TIDs on all setup links), as for a beacon without a TTLM
+ * element. Needed because the beacons may not reach us, e.g. while the
+ * firmware filters them.
+ */
+static void ieee80211_adv_ttlm_end_work(struct wiphy *wiphy,
+					struct wiphy_work *work)
+{
+	struct ieee80211_sub_if_data *sdata =
+		container_of(work, struct ieee80211_sub_if_data,
+			     u.mgd.ttlm_end_work.work);
+
+	if (!sdata->u.mgd.ttlm_info.active)
+		return;
+
+	sdata_info(sdata, "advertised TTLM expired, restoring default mapping\n");
+	memset(&sdata->u.mgd.ttlm_info, 0, sizeof(sdata->u.mgd.ttlm_info));
+	if (ieee80211_vif_set_links(sdata, sdata->vif.valid_links, 0)) {
+		sdata_info(sdata, "Failed setting valid/dormant links\n");
+		return;
+	}
+	ieee80211_vif_cfg_change_notify(sdata, BSS_CHANGED_MLD_VALID_LINKS);
 }
 
 static bool ieee80211_process_adv_ttlm(struct ieee80211_sub_if_data *sdata,
@@ -8091,6 +8131,8 @@ static bool ieee80211_process_adv_ttlm(struct ieee80211_sub_if_data *sdata,
 			wiphy_hrtimer_work_cancel(sdata->local->hw.wiphy,
 						  &sdata->u.mgd.ttlm_work);
 		} else if (sdata->u.mgd.ttlm_info.active) {
+			wiphy_hrtimer_work_cancel(sdata->local->hw.wiphy,
+						  &sdata->u.mgd.ttlm_end_work);
 			/* if no TID-to-link element, set to default mapping in
 			 * which all TIDs are mapped to all setup links
 			 */
@@ -10082,6 +10124,8 @@ void ieee80211_sta_setup_sdata(struct ieee80211_sub_if_data *sdata)
 				ieee80211_sta_handle_tspec_ac_params_wk);
 	wiphy_hrtimer_work_init(&ifmgd->ttlm_work,
 				ieee80211_tid_to_link_map_work);
+	wiphy_hrtimer_work_init(&ifmgd->ttlm_end_work,
+				ieee80211_adv_ttlm_end_work);
 	wiphy_delayed_work_init(&ifmgd->neg_ttlm_timeout_work,
 				ieee80211_neg_ttlm_timeout_work);
 	wiphy_work_init(&ifmgd->teardown_ttlm_work,
-- 
2.45.2


