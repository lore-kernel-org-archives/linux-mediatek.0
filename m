Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FA7606A31D
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 04:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oWaJPviY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/7F0nZt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=; b=oWaJPviYmGD+wv
	z+oZxgm+sxIxzyeniEmWXc8AGnT5fKRWbkzNxKm6cLkyo2O3MFO17DJWm2R/Drss8t9pLniuf+SAw
	UEwtpEV9s5mPawPIo7hH7H20+93JzKcUoEXsrlpTQYpMzyL68rBXYtf0OY/GkOeBdQsnjbl1GeWWw
	1ulKnNZWF6P3Oaq31MwW0CPzUTWZCTP4eryrBShNbMICJ3K6cQYXAX0AVlyouBOvPYur9QZJ7H+b8
	0uwU1uQWAf/WB+qgqegK0nKcDoOOffnIBFwT3SpEHeeeLvLx+h5j9gRvDv5u9Ux5YmniIp8V89JgT
	Zlzkko5WRAevXNU/2lhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9K-00000002Vjl-1RUH;
	Sat, 12 Dec 2026 04:55:58 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF95-00000002VX1-0dCT
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:44 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f045b921caso9938015ad.3
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 20:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051342; x=1797656142; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
        b=z/7F0nZtM2pCU8NmpD8aFES7d6E9FjQ3oSKtjFJ+IqCTw111lHnjP2ulmaJ7F0NDm5
         Skt/mmLt4lazfGKULMwiGVRgx5aQdI7DxppElXjGxseRyFbzwcPXd5ugqF4Ip6w4srXU
         BbtOX3DLRKJH7vvjH3LQmc+CbdmaGufeDS2+zSdlZNhttf/teWVvj7km6ab5oNQ9GWaH
         FGPiJhdlY8/d5mZrWmB8r7IRsUqa9GX9QTuHJFhP9n+tzRogwGS9uKr+DgKpv8j3aGpr
         hNDCRW9LiHbaZ4pfqg5M45WraKFig1CNOdVoIsGyXzzh7orv3RyTy7wW1LdVANv0T8BL
         A51A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051342; x=1797656142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MU7k/AtFvEx2Dt6vkKlO/Nb7EYwTOLGS7UAyksqsd08=;
        b=NGVF9iwKK7/6G7BA7htdN3szU+msTDMNtPhMuTN2SDT+QAahRG0t1yErNUseM6DjiH
         i9sV5HnCTnQAaZtRuysPFnD+tj4kzWP2F4sOzVgC+Sg+IZ6eqIAaI2WuEMjwFt96gkrt
         8gDx7P/mg0QY8RYytO3VHVfPucVh6P38yJ0c2oZWY8RLd5t9OO6ze0yWasAkpB0D8Bvs
         OelZ1hje3uK74VKR+J4TAfhG6UdSdZZPIvoV8J6PDoZUhMk6dBqPPWJf+7AoIGAtNXTZ
         5Y9Ch0yTDO1uiYpvePaf1SRr00FksPm31pDzdhbJh8GNUdJ06B0I2TsX2B8mMoiE6gih
         MN/g==
X-Forwarded-Encrypted: i=1; AL+hErET4bEbgHUaYD3b0sdgXnCbw7FBYNOQuIzZog3Q/d8uk3tEYM7Q53nRWTfHY7hRihlXgQheSzABN5Lbj0UWkQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFT+XF+93n7ZqOa2c2t24owupsFqPQqhhknCql8IlL/h7FmUn25
	M8vIxPP7JOiNjQnCMUimGEAm4gKM07CfT9AifcWQkyhVAJ4OKBcgVTcy
X-Gm-Gg: AZFdTZdkEo3tUo7MhEXvnxPT1/t+YQHbkZEU/tDlbkMP1oIqnq5KuT4qYr+tDcxSK34
	JvGCNzawLbKxOHffDUmIayOxr+QM24Yi977qtKQJjg3Reakhj2442rUStd7SR69ER+pELe52TUs
	3d99FUsbDzDcwn9ZaV9+Z9mtmGfY7hTeeZWFLeK057qO8KUCkTXL/6ijK58r5ZF2iGmev00YnSQ
	w5ewwNg2i4N0A96NxTh+LWvcY98e4OnkkW3RVMYbpdNTz9o5BwDvcXFb+AHsKWjEYO2rBJSMLFy
	rHARjyR4U7nQCPHwFpcwF7dmTV5wJrAD1OcHZzPp3Op1zH7xqDQ/NGhUJVqdgmDz95vFKk3DBka
	irYASS/aaugSIGw7tPBLy71LdX4p7Zn+9E7dheGwcPZ6JsQPgsFMfmYABO6zeoh3xihI5YnJmoJ
	WnApjbwx+XwWpUJ2wBYrfs3bMjLjLjpb8/mAoN9kp9V9oDyY1IeHNSULmiTqayxGKqjIyxxKRCh
	iactCsgSyFO+iNHts8jHOWdr3LX1PkOy3qkTU2mTeMRc4FU0iet5jwu2dKmqgZ/oG1oAwHTrtUo
	EIhzj0jWJHMsWUYE9eSRrKJROKpzQvK/MW9RZMQC1FZME9gXzJ3kcFBbv+OAX8t3qPhrwQ5j9qw
	UGAbTLqq3pQVi7Rm6Qx5K1umyVsBWa2YgYm7e4dPCNyWexzs983VGtq9F7xv/0yLFTguLHNVFN9
	UvatJdUCLCRyxy64HYK+SKHS5l6nC7sURuqFCwPExjQFB8F2GgKr4d/7qiWue2bxey8AV5DG3wm
	Fu8cT3P
X-Received: by 2002:a17:903:37cc:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f4a92cf805mr58715ad.36.1797051342506;
        Fri, 11 Dec 2026 20:55:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:42 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 05/10] wifi: mt76: keep skipped txqs scheduled while off-channel
Date: Fri, 11 Dec 2026 20:55:22 -0800
Message-ID: <20261212045527.1437149-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205543_201296_27E481E5 
X-CRM114-Status: GOOD (  20.69  )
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

mt76_txq_schedule_list() takes a txq from ieee80211_next_txq() before it
checks whether the phy is off-channel or in reset, and skips it if so.
ieee80211_next_txq() has already taken the txq off mac80211's schedule
list at that point, and only ieee80211_return_txq() or a new frame for
the txq puts it back. The txq is never returned, so the frames it holds
stay queued after the phy is back on its channel, until another frame
is queued to the same txq.

On an MT7612U station, any frame queued during the off-channel part of a
software scan was stuck like this. With a single ping running, that took
the link down for 4 to 27 seconds after every off-channel scan: one
frame sat in the TID 0 txq for the whole stall (mac80211 debugfs aqm
backlog 1), no data frame left the radio (air capture), and ping's
sendto() failed with EAGAIN because the stuck frame held its small send
buffer. mac80211's QoS Null probes, which don't go through the txq, kept
going out meanwhile.

Return the skipped txqs once the scheduling round is over, so that the
tx worker that __mt76_set_channel() schedules after the channel switch
finds them again. They are not returned right away: with airtime
fairness, ieee80211_return_txq() puts a station txq with frames back at
the head of the schedule, where ieee80211_next_txq() would find it again
and end the round. On a device with several radios sharing one wiphy,
the txqs of the radios that are on their channel would then never be
reached. Keep the skipped txqs in an array on the stack rather than on a
list through the txq: the reset paths of mt7615, mt7915 and mt7996 run a
scheduling round while the tx worker can be running one, and both can
get the same txq. If more txqs are skipped than the array holds, the
rest are returned right away.

With this, over six off-channel scans with a 10 Hz ping, the longest
gap went from 27.3 s to under 0.9 s.

Fixes: 716cc146d580 ("wifi: mt76: add multi-radio support to tx scheduling")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/tx.c | 37 +++++++++++++++++++++----
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index b022d3843473..3af99475671b 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -572,17 +572,21 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 static int
 mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 {
+	struct ieee80211_hw *hw = phy->hw;
 	struct mt76_dev *dev = phy->dev;
+	struct ieee80211_txq *skipped[16];
 	struct ieee80211_txq *txq;
 	struct mt76_txq *mtxq;
 	struct mt76_wcid *wcid;
 	struct mt76_queue *q;
+	int n_skipped = 0;
 	int ret = 0;
+	int i;
 
 	while (1) {
 		int n_frames = 0;
 
-		txq = ieee80211_next_txq(phy->hw, qid);
+		txq = ieee80211_next_txq(hw, qid);
 		if (!txq)
 			break;
 
@@ -592,8 +596,22 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 
 		phy = mt76_dev_phy(dev, wcid->phy_idx);
-		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
+		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel) {
+			/* ieee80211_next_txq() took the txq off the schedule,
+			 * and only returning it or a new frame for it puts it
+			 * back. Return it once the round is over: returned
+			 * now, it could go back to the head of the schedule
+			 * and end the round before the txqs of other radios.
+			 * Keep them on the stack: the reset paths of some
+			 * drivers run a round of their own while the tx worker
+			 * may be running one, and both can get the same txq.
+			 */
+			if (n_skipped < ARRAY_SIZE(skipped))
+				skipped[n_skipped++] = txq;
+			else
+				ieee80211_return_txq(hw, txq, false);
 			continue;
+		}
 
 		q = phy->q_tx[qid];
 
@@ -606,8 +624,10 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 			ieee80211_return_txq(phy->hw, txq, false);
 
-			if (unlikely(n_frames < 0))
-				return n_frames;
+			if (unlikely(n_frames < 0)) {
+				ret = n_frames;
+				break;
+			}
 			ret += n_frames;
 			continue;
 		}
@@ -636,12 +656,17 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 		ieee80211_return_txq(phy->hw, txq, false);
 
-		if (unlikely(n_frames < 0))
-			return n_frames;
+		if (unlikely(n_frames < 0)) {
+			ret = n_frames;
+			break;
+		}
 
 		ret += n_frames;
 	}
 
+	for (i = 0; i < n_skipped; i++)
+		ieee80211_return_txq(hw, skipped[i], false);
+
 	return ret;
 }
 
-- 
2.56.1


