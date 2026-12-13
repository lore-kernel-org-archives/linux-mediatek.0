Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB72606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 04:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cwJ7CI6Y;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=eXkHr3dv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vjAFGQT+JRcTMTWxzToullVfF+hzT75NoM0KkqJZoGo=; b=cwJ7CI6Y/C8xEltEEEiXEGIDDQ
	z+OXq5RYxfL2oS0kNxyIf6+hTNfXjxNDAEoNyUZe/QE54hVm+l9TS0R8lLnS7K4XArhYIIfcwf2yw
	WJGGOKSG0qOkBm3v5T7MQcx9vsGWfejm0gUzUX/FZegHGwZ9g25h92rtTK8Lu1HPPTl3DWXPUkfQA
	xUWf2VLuEMZtCU5+dL6HfPEumayDPfJZHjMwFUen5PZyxEVMO8Jw3Rxrft91zcFs40JZdEbMBKWR7
	Gb9e4wvWOc2oPownQoAcJpA2tP8vmmarVkb8MsqZEIi64RA3p+IirGTWL1aOpYX+IguEaXUB/GpO4
	T4OjOlWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcbZY-00000003y0t-3E7E;
	Sun, 13 Dec 2026 04:52:32 +0000
Received: from mail-4398.protonmail.ch ([185.70.43.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcbZU-00000003y0V-3un1
	for linux-mediatek@lists.infradead.org;
	Sun, 13 Dec 2026 04:52:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1797137538; x=1797396738;
	bh=vjAFGQT+JRcTMTWxzToullVfF+hzT75NoM0KkqJZoGo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=eXkHr3dvi/sRBz54cnMF+53sBL0GP33ozQcTS+YjjdWBY3Rv/qrhjVAVtQqR8/+W7
	 gPbmgGURE7pSrVHr7yjGm6A5qkxps3kApmMz+4uNEXcuMCn9IINAE50reeotxxwLK8
	 qsM06oS7fImilneh9NCU0Pkonk7RSCRsF1bThT9dh8Y3mLenlcFtxARr/eYlL5UYbX
	 h8cf2LOaMtovPoeRe5MFhzwLXBBBDmnAgW4YPYKBv6bqdKZeqdU/Ez4tDUGFGikE3H
	 +M5z9rIaT8QBnzT8SJ5ofKeNRuZHyuXYU8W1WaKYYikFHQByf6XCFm3cWdWpbqQpvZ
	 u0l7xFczwufPw==
Date: Sun, 13 Dec 2026 04:52:12 +0000
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: [PATCH] wifi: mt76: mt7915: synchronize station removal with polling
Message-ID: <179713752576.2937128.6699460396531023766@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 201d813cece1490ea76f6a17009c9bb98062d2a5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_205229_657051_959AEA5C 
X-CRM114-Status: UNSURE (   7.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7915_mac_sta_poll() moves pending stations from sta_poll_list to a
private list. It removes each station from the private list before
dropping sta_poll_lock and continues to access its driver-private data.

Station teardown can run after that list deletion. In that case,
mt7915_mac_sta_remove() sees an empty poll_list and returns, allowing
mac80211 to free the station while the poller still uses it.

The synchronize_net() between the mac80211 station removal phases does
not close this race because the poller can enter its RCU read-side
critical section after that grace period.

Enter the RCU section before detaching the global poll list, and wait for
pre-existing pollers in mt7915_mac_sta_remove() before returning.

The issue was found by static analysis.

This race was reproduced as:

  BUG: KASAN: slab-use-after-free in mt7915_mac_sta_poll

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chips=
ets")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c  | 4 ++--
 drivers/net/wireless/mediatek/mt76/mt7915/main.c | 3 +++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/=
wireless/mediatek/mt76/mt7915/mac.c
index b3d4abf6a9edd..95c30f1a06ea9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -102,12 +102,12 @@ static void mt7915_mac_sta_poll(struct mt7915_dev *de=
v)
 =09LIST_HEAD(sta_poll_list);
 =09int i;
=20
+=09rcu_read_lock();
+
 =09spin_lock_bh(&dev->mt76.sta_poll_lock);
 =09list_splice_init(&dev->mt76.sta_poll_list, &sta_poll_list);
 =09spin_unlock_bh(&dev->mt76.sta_poll_lock);
=20
-=09rcu_read_lock();
-
 =09while (true) {
 =09=09bool clear =3D false;
 =09=09u32 addr, val;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/main.c b/drivers/net=
/wireless/mediatek/mt76/mt7915/main.c
index a03d89aabe809..7d5b9bc9d8673 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
@@ -896,6 +896,9 @@ void mt7915_mac_sta_remove(struct mt76_dev *mdev, struc=
t ieee80211_vif *vif,
 =09if (!list_empty(&msta->rc_list))
 =09=09list_del_init(&msta->rc_list);
 =09spin_unlock_bh(&mdev->sta_poll_lock);
+
+=09/* Wait for a poller that moved the station to its private list. */
+=09synchronize_rcu();
 }
=20
 static void mt7915_tx(struct ieee80211_hw *hw,
--=20
2.43.0



