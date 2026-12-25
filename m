Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812B7606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 02:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j3e0G6X4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHD6f1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GjXKriF3oD7ueI0tdnQ2tIzySD2uOdTsU2O5yUQ1ktM=; b=j3e0G6X4Tmg4dmdScExYe6aGAk
	demDhtBjSLybpKmI1g4fiGMZTxO75lr26mcQeyDMwOmxczJK6PcnbMG2vePKcw4mq6Wma8Rke/82W
	0EubwSuPtvTsJR9aRnMUm9IaB9D7p0lRM5dMjtyAm1eWeT47+8UHHjI6QoxbT77STzXwxnejvfUO5
	jsOZgct2XmRosAzcXqT8NZ7TC0rvFSC6ZiCf9SZglVcn98CBpZc/FjB6OnivAQ9myfOZi6leIA5HC
	66JtBqxwfPfAIXNMN48uD2oC1Cj4PJ1jXXpe2Aiu+LfYR8hFgIq2J2aAx8nIXbo0IvDJjLeyKbIvQ
	ZQyGbhHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUu-0000000Fvbh-14Yp;
	Fri, 25 Dec 2026 02:57:36 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUq-0000000FvZy-2zn1
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 02:57:34 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-15ea896ddc8so3912243c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 18:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167452; x=1798772252; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GjXKriF3oD7ueI0tdnQ2tIzySD2uOdTsU2O5yUQ1ktM=;
        b=hfxHD6f1WFjrKlZBUljq6JN2drfTteeSviHzbgC9SOffTA8ULwVDjT1fwd3EKY8CVY
         Lh8H+GV4NwkgiHcokA2kvDcT6Se8Xht/ZNmaUD2aw6JKeJMhfn5oKf3D14BSye/LyHKK
         ogXKQ7YS18TUd9JICRkLbZ7tOzK9p8xz7wPaWS28ShOWRjMdKeBC3qxoqPV39Gmc3MOl
         BRcEb6+oTijC4UG6Ie1nvzY3NaZkYVFHom/H3ElR9l2faKbLeMR3VDYGRFFoUt3NuwKB
         8LD3oHb/fcZMVP2m9v/ee1fnd1VCfkSUZTsvrV1TFUhhxCUvlVxxd304BKhGkTchmjjM
         vjgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167452; x=1798772252;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GjXKriF3oD7ueI0tdnQ2tIzySD2uOdTsU2O5yUQ1ktM=;
        b=cx9cJxSirgPig/kBEBu/NCEFe8AysuXGnZWDxNNtr0E5iGIUipighyGy7wooN31I/5
         nWVu8NGoHKHHEbvNzVfJzWgQMJv2O81MMOOm568UxBJEgPLj7qjkR50y+fWO1zxH/GEC
         Lpo8frZVLa2jE3ZRmsficG9Mx2qiWah1uZcrym+L0YUiGdmP1NmozYWgwMhSVqlcHHCF
         iJ9dmdg9ixStP/Z/w/VZLK59ttaHnlyklQT6UW6TpW0ef1oaBm9qO+IoQtLTQuFJayeF
         IOEZSMxNGTiZJbXKKUjGiL0Mv71vmEtiGmAeOr8YiXjS1BYThvDaLgXZt2U3RZgv55BB
         j+sA==
X-Forwarded-Encrypted: i=1; AL+hErFJBKmGeMcghmiczMvoGx2ufJv+k6VD+UHIxhEt7kUBlmLQbVr7+0rWQydWDtS3STOFRspp1VPzeLksJTyoNA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEyatbo8s+y0sf7ykiPX6e7om0Sf7N+g0yZ6hgajpBWJi56EtXr
	JsBCN3R+5QzpSK0HOmYGKnljRYwnJB5ylYyk0jjpD1RAZ5NEgH+QHLQt
X-Gm-Gg: AZFdTZdVcsyK6qLdlCJhZoHlTk5i9LOtfF2TYsLauA5mnINkZw9MCkkfn7PPhyXkK7c
	1KX9y/+EIdDaS7fBnIHClnYmyw8RQFtw5EdRFYGYxIQqKocpHNB49Yj17FotmjHD0VKIhlPIAb9
	YTNN+zhzndQ/5Y5NgBr8U+MohYZNkQjO3JVbKMBoBJ+GHv1qjKmzE5/xSsOgDLn2mzS8FqvyokE
	yHXTL9xe0Sn5c/7EUHewfWM41zRskjizgy2yyPrQ9BgNKWk7M7aJQHl37rqkHDIUPvZmX3YYbEQ
	5xQkXr5UcjE5ZZ41rIBOXjxHZ2zru9xEH/tiTx9Iiw6hLU23ygG2LGSjPJwDm/FJZYPk4hSjCFR
	w86oJ93oCq3npAAWS/tA3bjR/zhJ+1yDmZPtu0UzzwkCVKIPRgDr5i4p1O5ri0hOK3FGssdH8b9
	riwJYWup+9VvZOVPDekVL3g7BLPkDUs4KPEbJap2UbIpQYlT8DoPMqJEetB7B/2OTD2dYlZ1jw7
	0cp01PWogsdAOptLksRjYVPsvh57mifJy+6LB5YSIK0Q8fhSc5lwfzOZ9lcpRwwGpFPn8sKYkR0
	6picWrNcdxOb3NLMkF9Tj1Y/RNT+fMgnKXOO7JhS0E0+Hr4aZ09aaTcgM+13a3H9B8oT5xfdu8f
	D
X-Received: by 2002:a05:7022:b1a2:20b0:1c9:88ba:1d3f with SMTP id a92af1059eb24-1c9b7db111cmr9584860c88.22.1798167451580;
        Thu, 24 Dec 2026 18:57:31 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm54476517c88.7.2026.12.24.18.57.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:57:31 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH net] net: airoha: ppe: track PPE flow slot ownership
Date: Thu, 24 Dec 2026 18:57:25 -0800
Message-ID: <20261225025725.103374-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_185733_313511_D8824BB7 
X-CRM114-Status: GOOD (  22.38  )
X-Spam-Score: -1.9 (-)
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

When a hardware PPE entry ages out and transitions out of BIND, a new L3
flow or L2 subflow can reuse the same hardware slot while the previous
software flow entry still caches that slot index in e->hash.

This causes three bugs:
1. When the stale software entry is torn down,
   airoha_ppe_foe_remove_flow() unconditionally invalidates e->hash and
   clobbers the active flow that reused the slot.
2. In airoha_ppe_foe_flow_l2_entry_update(), a stale FLOW_TYPE_L2_SUBFLOW
   (whose software e->data is zeroed and cannot be verified with
   airoha_ppe_foe_compare_entry()) reads the replacement flow's BIND
   state and fresh timestamp, keeping the dead subflow alive.
3. In airoha_ppe_flow_update_stats() (called from both
   airoha_ppe_flow_offload_stats() and airoha_ppe_flow_offload_destroy()),
   e->hash is read without ppe_lock and without verifying ownership (or
   FLOW_TYPE_L4), so concurrent slot reassignment can attribute a
   replacement flow's counters or read an invalidated sentinel.

In addition, airoha_ppe_foe_commit_entry() mutates hwe before checking
whether eth->npu is still present, and its callers ignore commit errors.

Track the active software owner of each hardware PPE slot in
ppe->foe_owner[] under ppe_lock:
- Check eth->npu before mutating hwe for non-INVALID commits in
  airoha_ppe_foe_commit_entry() (while still allowing INVALID teardown
  writes when eth->npu is absent), and report whether hardware flow
  stats were reset.
- In airoha_ppe_foe_insert_entry(), check slot ownership and the
  subflow's own hardware slot state before retiring a stale subflow
  (clearing ppe->foe_owner[] before resetting e->hash so removal never
  leaves a dangling owner pointer), preserve upstream oldest-match L4
  rule selection and commit the selected entry once. When moving an L4
  entry to a new hash, invalidate any still-BIND old slot first and
  abort on failure so the old slot remains tracked for teardown.
- Claim ownership whenever a hardware commit was actually issued (i.e.
  err != -ENODEV, including an SRAM ACK timeout whose write may still
  complete late), detaching any displaced prior owner, starting
  e->stats at zero when hardware counters were reset (avoiding lost
  early packets or post-reset underflow) or snapshotting the current
  counter baseline when they were not reset, and freeing a subflow
  entry on -ENODEV.
- Invalidate hardware state in airoha_ppe_foe_remove_flow() only when
  the entry still owns ppe->foe_owner[e->hash] (always clearing the
  pointer before the caller frees e).
- Verify ownership under ppe_lock in airoha_ppe_foe_flow_l2_entry_update()
  and airoha_ppe_foe_flow_entry_update(), collecting the final L4
  counter delta for a matching tuple before detaching aged-out non-BIND
  entries without overwriting e->data.ib1 with UNBIND.

The slot-reuse race was spotted by code inspection while auditing
Airoha AN7581 PPE offload lifetimes; compile-tested against net with
aarch64 GCC 15.3.0 -Werror and hardware-verified on an Airoha AN7581
board (Gemtek XR1710G, Linux 6.18.68) with 61 bidirectional IPv4 NAT
flowtable-offloaded flows (122 hardware BND PPE entries, 39k+ packets
sustained plus 60-flow churn) binding, updating, and tearing down
cleanly to 0 entries without kernel warnings.

Fixes: 00a7678310fe ("net: airoha: Introduce flowtable offload support")
Fixes: cd53f622611f ("net: airoha: Add L2 hw acceleration support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_eth.h |   1 +
 drivers/net/ethernet/airoha/airoha_ppe.c | 211 ++++++++++++++++++-----
 2 files changed, 166 insertions(+), 46 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_eth.h b/drivers/net/ethernet/airoha/airoha_eth.h
index d270729..5699b4d 100644
--- a/drivers/net/ethernet/airoha/airoha_eth.h
+++ b/drivers/net/ethernet/airoha/airoha_eth.h
@@ -637,6 +637,7 @@ struct airoha_ppe {
 
 	struct rhashtable l2_flows;
 
+	struct airoha_flow_table_entry **foe_owner;
 	struct hlist_head *foe_flow;
 	u16 *foe_check_time;
 
diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90..ee1550a 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -630,7 +630,7 @@ static void airoha_ppe_foe_flow_stats_reset(struct airoha_ppe *ppe,
 		airoha_ppe_foe_flow_stat_entry_reset(ppe, npu, i);
 }
 
-static void airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
+static bool airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
 					     struct airoha_npu *npu,
 					     struct airoha_foe_entry *hwe,
 					     u32 hash)
@@ -642,13 +642,13 @@ static void airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
 
 	ppe_num_stats_entries = airoha_ppe_get_total_num_stats_entries(ppe);
 	if (ppe_num_stats_entries < 0)
-		return;
+		return false;
 
 	if (airoha_ppe_foe_get_flow_stats_index(ppe, hash, &index))
-		return;
+		return false;
 
 	if (index >= ppe_num_stats_entries)
-		return;
+		return false;
 
 	if (type == PPE_PKT_TYPE_BRIDGE) {
 		data = &hwe->bridge.data;
@@ -666,7 +666,7 @@ static void airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
 
 	pse_port = FIELD_GET(AIROHA_FOE_IB2_PSE_PORT, *ib2);
 	if (pse_port == FE_PSE_PORT_CDM4)
-		return;
+		return false;
 
 	airoha_ppe_foe_flow_stat_entry_reset(ppe, npu, index);
 
@@ -683,6 +683,8 @@ static void airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
 		  AIROHA_FOE_IB2_PSE_QOS);
 	*ib2 |= FIELD_PREP(AIROHA_FOE_IB2_PSE_PORT, 6) |
 		FIELD_PREP(AIROHA_FOE_IB2_NBQ, nbq);
+
+	return true;
 }
 
 static struct airoha_foe_entry *
@@ -769,32 +771,39 @@ static int airoha_ppe_foe_commit_sram_entry(struct airoha_ppe *ppe, u32 hash)
 
 static int airoha_ppe_foe_commit_entry(struct airoha_ppe *ppe,
 				       struct airoha_foe_entry *e,
-				       u32 hash, bool rx_wlan)
+				       u32 hash, bool rx_wlan,
+				       bool *stats_reset)
 {
 	u32 sram_num_entries = airoha_ppe_get_total_sram_num_entries(ppe);
 	struct airoha_foe_entry *hwe = ppe->foe + hash * sizeof(*hwe);
 	u32 ts = airoha_ppe_get_timestamp(ppe);
 	struct airoha_eth *eth = ppe->eth;
 	struct airoha_npu *npu;
+	bool invalid = FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, e->ib1) ==
+		       AIROHA_FOE_STATE_INVALID;
+	bool reset = false;
 	int err = 0;
 
-	memcpy(&hwe->d, &e->d, sizeof(*hwe) - sizeof(hwe->ib1));
-	wmb();
-
-	e->ib1 &= ~AIROHA_FOE_IB1_BIND_TIMESTAMP;
-	e->ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_TIMESTAMP, ts);
-	hwe->ib1 = e->ib1;
-
 	rcu_read_lock();
 
 	npu = rcu_dereference(eth->npu);
-	if (!npu) {
+	if (!npu && !invalid) {
 		err = -ENODEV;
 		goto unlock;
 	}
 
-	if (!rx_wlan)
-		airoha_ppe_foe_flow_stats_update(ppe, npu, hwe, hash);
+	memcpy(&hwe->d, &e->d, sizeof(*hwe) - sizeof(hwe->ib1));
+	/* Ensure entry payload is visible before publishing ib1. */
+	wmb();
+
+	e->ib1 &= ~AIROHA_FOE_IB1_BIND_TIMESTAMP;
+	e->ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_TIMESTAMP, ts);
+	hwe->ib1 = e->ib1;
+
+	if (npu && !rx_wlan)
+		reset = airoha_ppe_foe_flow_stats_update(ppe, npu, hwe, hash);
+	if (stats_reset)
+		*stats_reset = reset;
 
 	if (hash < sram_num_entries)
 		err = airoha_ppe_foe_commit_sram_entry(ppe, hash);
@@ -804,6 +813,61 @@ unlock:
 	return err;
 }
 
+static int airoha_ppe_foe_invalidate_old_slot(struct airoha_ppe *ppe,
+					      struct airoha_flow_table_entry *e,
+					      u32 new_hash)
+{
+	struct airoha_foe_entry *old_hwe;
+
+	lockdep_assert_held(&ppe_lock);
+
+	if (e->hash == 0xffff || e->hash == new_hash ||
+	    ppe->foe_owner[e->hash] != e)
+		return 0;
+
+	old_hwe = airoha_ppe_foe_get_entry_locked(ppe, e->hash);
+	if (!old_hwe)
+		return -EIO;
+
+	if (FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, old_hwe->ib1) ==
+	    AIROHA_FOE_STATE_BIND) {
+		struct airoha_foe_entry invalid = *old_hwe;
+		int err;
+
+		invalid.ib1 &= ~AIROHA_FOE_IB1_BIND_STATE;
+		invalid.ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
+					  AIROHA_FOE_STATE_INVALID);
+		err = airoha_ppe_foe_commit_entry(ppe, &invalid, e->hash,
+						  true, NULL);
+		if (err)
+			return err;
+	}
+
+	ppe->foe_owner[e->hash] = NULL;
+	e->hash = 0xffff;
+
+	return 0;
+}
+
+static void airoha_ppe_foe_set_owner(struct airoha_ppe *ppe,
+				     struct airoha_flow_table_entry *e,
+				     u32 hash, bool stats_reset)
+{
+	struct airoha_flow_table_entry *prev;
+
+	lockdep_assert_held(&ppe_lock);
+
+	prev = ppe->foe_owner[hash];
+	if (prev && prev != e)
+		prev->hash = 0xffff;
+
+	ppe->foe_owner[hash] = e;
+	e->hash = hash;
+	memset(&e->stats, 0, sizeof(e->stats));
+	if (e->type == FLOW_TYPE_L4 && !stats_reset)
+		airoha_ppe_foe_entry_get_stats(ppe, hash, &e->stats);
+}
+
 static void airoha_ppe_foe_remove_flow(struct airoha_ppe *ppe,
 				       struct airoha_flow_table_entry *e)
 {
@@ -811,10 +875,15 @@ static void airoha_ppe_foe_remove_flow(struct airoha_ppe *ppe,
 
 	hlist_del_init(&e->list);
 	if (e->hash != 0xffff) {
-		e->data.ib1 &= ~AIROHA_FOE_IB1_BIND_STATE;
-		e->data.ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
-					  AIROHA_FOE_STATE_INVALID);
-		airoha_ppe_foe_commit_entry(ppe, &e->data, e->hash, false);
+		if (ppe->foe_owner[e->hash] == e) {
+			e->data.ib1 &= ~AIROHA_FOE_IB1_BIND_STATE;
+			e->data.ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
+						  AIROHA_FOE_STATE_INVALID);
+			airoha_ppe_foe_commit_entry(ppe, &e->data, e->hash,
+						    false, NULL);
+			/* Always detach owner before the caller frees e. */
+			ppe->foe_owner[e->hash] = NULL;
+		}
 		e->hash = 0xffff;
 	}
 	if (e->type == FLOW_TYPE_L2_SUBFLOW) {
@@ -858,7 +927,8 @@ airoha_ppe_foe_commit_subflow_entry(struct airoha_ppe *ppe,
 	u32 mask = AIROHA_FOE_IB1_BIND_PACKET_TYPE | AIROHA_FOE_IB1_BIND_UDP;
 	struct airoha_foe_entry *hwe_p, hwe;
 	struct airoha_flow_table_entry *f;
-	int type;
+	bool stats_reset;
+	int type, err;
 
 	hwe_p = airoha_ppe_foe_get_entry_locked(ppe, hash);
 	if (!hwe_p)
@@ -868,10 +938,6 @@ airoha_ppe_foe_commit_subflow_entry(struct airoha_ppe *ppe,
 	if (!f)
 		return -ENOMEM;
 
-	hlist_add_head(&f->l2_subflow_node, &e->l2_flows);
-	f->type = FLOW_TYPE_L2_SUBFLOW;
-	f->hash = hash;
-
 	memcpy(&hwe, hwe_p, sizeof(*hwe_p));
 	hwe.ib1 = (hwe.ib1 & mask) | (e->data.ib1 & ~mask);
 
@@ -894,19 +960,28 @@ airoha_ppe_foe_commit_subflow_entry(struct airoha_ppe *ppe,
 	}
 
 	hwe.bridge.data = e->data.bridge.data;
-	airoha_ppe_foe_commit_entry(ppe, &hwe, hash, rx_wlan);
+	err = airoha_ppe_foe_commit_entry(ppe, &hwe, hash, rx_wlan,
+					  &stats_reset);
+	if (err == -ENODEV) {
+		kfree(f);
+		return err;
+	}
 
-	return 0;
+	hlist_add_head(&f->l2_subflow_node, &e->l2_flows);
+	f->type = FLOW_TYPE_L2_SUBFLOW;
+	f->hash = 0xffff;
+	airoha_ppe_foe_set_owner(ppe, f, hash, stats_reset);
+
+	return err;
 }
 
 static void airoha_ppe_foe_insert_entry(struct airoha_ppe *ppe,
 					struct sk_buff *skb,
 					u32 hash, bool rx_wlan)
 {
-	struct airoha_flow_table_entry *e;
+	struct airoha_flow_table_entry *e, *target = NULL;
 	struct airoha_foe_bridge br = {};
 	struct airoha_foe_entry *hwe;
-	bool commit_done = false;
 	struct hlist_node *n;
 	u32 index, state;
 
@@ -923,8 +998,21 @@ static void airoha_ppe_foe_insert_entry(struct airoha_ppe *ppe,
 	index = airoha_ppe_foe_get_entry_hash(ppe, hwe);
 	hlist_for_each_entry_safe(e, n, &ppe->foe_flow[index], list) {
 		if (e->type == FLOW_TYPE_L2_SUBFLOW) {
-			state = FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, hwe->ib1);
+			struct airoha_foe_entry *sub_hwe;
+
+			if (e->hash == 0xffff ||
+			    ppe->foe_owner[e->hash] != e) {
+				airoha_ppe_foe_remove_flow(ppe, e);
+				continue;
+			}
+			sub_hwe = airoha_ppe_foe_get_entry_locked(ppe, e->hash);
+			if (!sub_hwe)
+				continue;
+
+			state = FIELD_GET(AIROHA_FOE_IB1_BIND_STATE,
+					  READ_ONCE(sub_hwe->ib1));
 			if (state != AIROHA_FOE_STATE_BIND) {
+				ppe->foe_owner[e->hash] = NULL;
 				e->hash = 0xffff;
 				airoha_ppe_foe_remove_flow(ppe, e);
 			}
@@ -934,13 +1022,19 @@ static void airoha_ppe_foe_insert_entry(struct airoha_ppe *ppe,
 		if (!airoha_ppe_foe_compare_entry(e, hwe))
 			continue;
 
-		airoha_ppe_foe_commit_entry(ppe, &e->data, hash, rx_wlan);
-		commit_done = true;
-		e->hash = hash;
+		target = e;
 	}
 
-	if (commit_done)
+	if (target) {
+		bool stats_reset;
+
+		if (!airoha_ppe_foe_invalidate_old_slot(ppe, target, hash) &&
+		    airoha_ppe_foe_commit_entry(ppe, &target->data, hash,
+						rx_wlan, &stats_reset) != -ENODEV)
+			airoha_ppe_foe_set_owner(ppe, target, hash,
+						 stats_reset);
 		goto unlock;
+	}
 
 	airoha_ppe_foe_set_bridge_addrs(&br, eth_hdr(skb));
 	e = rhashtable_lookup_fast(&ppe->l2_flows, &br,
@@ -1025,6 +1119,12 @@ airoha_ppe_foe_flow_l2_entry_update(struct airoha_ppe *ppe,
 		u32 ib1, state;
 		int idle;
 
+		if (iter->hash == 0xffff ||
+		    ppe->foe_owner[iter->hash] != iter) {
+			airoha_ppe_foe_remove_flow(ppe, iter);
+			continue;
+		}
+
 		hwe = airoha_ppe_foe_get_entry_locked(ppe, iter->hash);
 		if (!hwe)
 			continue;
@@ -1032,6 +1132,7 @@ airoha_ppe_foe_flow_l2_entry_update(struct airoha_ppe *ppe,
 		ib1 = READ_ONCE(hwe->ib1);
 		state = FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, ib1);
 		if (state != AIROHA_FOE_STATE_BIND) {
+			ppe->foe_owner[iter->hash] = NULL;
 			iter->hash = 0xffff;
 			airoha_ppe_foe_remove_flow(ppe, iter);
 			continue;
@@ -1048,9 +1149,11 @@ airoha_ppe_foe_flow_l2_entry_update(struct airoha_ppe *ppe,
 }
 
 static void airoha_ppe_foe_flow_entry_update(struct airoha_ppe *ppe,
-					     struct airoha_flow_table_entry *e)
+					     struct airoha_flow_table_entry *e,
+					     struct flow_cls_offload *f)
 {
 	struct airoha_foe_entry *hwe_p, hwe = {};
+	struct airoha_foe_stats64 stats = {};
 
 	spin_lock_bh(&ppe_lock);
 
@@ -1062,12 +1165,30 @@ static void airoha_ppe_foe_flow_entry_update(struct airoha_ppe *ppe,
 	if (e->hash == 0xffff)
 		goto unlock;
 
+	if (ppe->foe_owner[e->hash] != e) {
+		e->hash = 0xffff;
+		goto unlock;
+	}
+
 	hwe_p = airoha_ppe_foe_get_entry_locked(ppe, e->hash);
 	if (!hwe_p)
 		goto unlock;
 
 	memcpy(&hwe, hwe_p, sizeof(*hwe_p));
 	if (!airoha_ppe_foe_compare_entry(e, &hwe)) {
+		ppe->foe_owner[e->hash] = NULL;
+		e->hash = 0xffff;
+		goto unlock;
+	}
+
+	airoha_ppe_foe_entry_get_stats(ppe, e->hash, &stats);
+	f->stats.pkts += (stats.packets - e->stats.packets);
+	f->stats.bytes += (stats.bytes - e->stats.bytes);
+	e->stats = stats;
+
+	if (FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, hwe.ib1) !=
+	    AIROHA_FOE_STATE_BIND) {
+		ppe->foe_owner[e->hash] = NULL;
 		e->hash = 0xffff;
 		goto unlock;
 	}
@@ -1078,9 +1199,10 @@ unlock:
 }
 
 static int airoha_ppe_entry_idle_time(struct airoha_ppe *ppe,
-				      struct airoha_flow_table_entry *e)
+				      struct airoha_flow_table_entry *e,
+				      struct flow_cls_offload *f)
 {
-	airoha_ppe_foe_flow_entry_update(ppe, e);
+	airoha_ppe_foe_flow_entry_update(ppe, e, f);
 
 	return airoha_ppe_get_entry_idle_time(ppe, e->data.ib1);
 }
@@ -1289,17 +1411,9 @@ static void airoha_ppe_flow_update_stats(struct airoha_eth *eth,
 					 struct flow_cls_offload *f,
 					 struct airoha_flow_table_entry *e)
 {
-	u32 idle = airoha_ppe_entry_idle_time(eth->ppe, e);
+	u32 idle = airoha_ppe_entry_idle_time(eth->ppe, e, f);
 
 	f->stats.lastused = jiffies - idle * HZ;
-	if (e->hash != 0xffff) {
-		struct airoha_foe_stats64 stats = {};
-
-		airoha_ppe_foe_entry_get_stats(eth->ppe, e->hash, &stats);
-		f->stats.pkts += (stats.packets - e->stats.packets);
-		f->stats.bytes += (stats.bytes - e->stats.bytes);
-		e->stats = stats;
-	}
 }
 
 static int airoha_ppe_flow_offload_destroy(struct airoha_eth *eth,
@@ -1625,6 +1739,11 @@ int airoha_ppe_init(struct airoha_eth *eth)
 	if (!ppe->foe)
 		return -ENOMEM;
 
+	ppe->foe_owner = devm_kcalloc(eth->dev, ppe_num_entries,
+				      sizeof(*ppe->foe_owner), GFP_KERNEL);
+	if (!ppe->foe_owner)
+		return -ENOMEM;
+
 	ppe->foe_flow = devm_kzalloc(eth->dev,
 				     ppe_num_entries * sizeof(*ppe->foe_flow),
 				     GFP_KERNEL);
-- 
2.43.0


