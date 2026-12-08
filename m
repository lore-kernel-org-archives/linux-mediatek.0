Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939B0606A682
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 20:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VO0u4iUg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6vexxCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=; b=VO0u4iUgy+4cEAXVHriV2pVO9q
	tsGHwlPYiwfDzB8xPmA2Rf9xq4/DmFn8Sr/gc2kKzqm9kmtcnyBpt6PTRY4wqeIVv75xJRiwS+jLY
	rL6ZEbJvphPn+tBktFWT4XpzjAwxapIo3sspFhB6mn57h+sxy7j+JO+UU6/aij5J66x8dWDEoQuDp
	qHBB/Rl4nWNFosj9kZdtbwAFT1ODAuh1Fv4YZ5ZcFt610ilGANYFHHAe3jloeHR+3IXuXFpyNQUEX
	iIH56YrXzbwLtOEAupIfKtWsisD3mbV/Ni37wG+q8ZPOJH3we3hXd0OwaabpdXsv5XzZ2ABw9uO40
	h2ecKarA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1yZ-0000000AHt7-0mBf;
	Tue, 08 Dec 2026 20:39:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1yE-0000000AHes-0hL2;
	Tue, 08 Dec 2026 20:39:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E55FE429C8;
	Tue,  8 Dec 2026 20:39:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796762369;
	b=2O91+0cXsMpqwocecdwqspTG3CnVbFUygXH319N9CpzkELXOvHeUGUpU8lIREXQdJgRi
	 P1TaP6fGf9Xkp3dBeVfXkSh01tAeER2It5rM9GMu5Unced12IjgbA8vazCDNwtDF50lkI
	 mF6auQjaXN7YbFNG9MHoTjWSV+OQA9vKEZKImnZu1oIKobXuK3Vrzr3hX9sNj0fTRTdxo
	 Usl5SFXSw8rGIOw2xnE8gjGgOAJXyNXat6w8bPxsp1g37OPaRUvPx2hbr7Lm9ylX5KXGu
	 HD1x8iFSYHVNXKmyK8cn8GyPinAQKB+8GH0abNa4t5s/4AF0r1ZI/BAmjN0dG//DtdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796762369;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	b=aS9Tj4QhCZ8v4LcT1ZjaAp0/j7XbWY5kwT6+5ckU496fLFM/xc0aA98e/6T2umjNCuvF
	 8F/cxvI4yQZQB+ttyo6i2mp3hDQoJGUUQI4rq8dAVz9Tu/ECuWxpFrsBxOxMCusfFxdy+
	 I3CC4Cyj0FQn8Klp5MntbwwxZyELVX5ifih4enQLvimvRfWqIRQvd1DWPqgsKcyOhj2zc
	 2gVmXn5t06KA2JS4jZnABfBETo3Hl1SuxOKEhKzAKIsUSPUnSZ86Z7s+HgWRVa64ilisS
	 kXuhK7h9gWLvWCFmi0J9ugmAc5ODqC/zWL6KzNDW/Ld5nhQcebrmaSrOPDD/oWKs9Tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1ED601F00A15;
	Tue,  8 Dec 2026 20:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762369;
	bh=BWcttV8nt/3t/c/PdrNw5l4NP5svsiqUaAzDhF9lGxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H6vexxCgR2ddEw0q/9pHyrr0jCWMxVwSA8XILTUtJfHrHZjN7I+8wzhorhygKStyq
	 SUUZwFPrqO8IYVUeqSeg7A1EOWDHTfo9kbgXce4zZgNI7FWPe1ME9LSeP3YN7fTBh+
	 fxkUvSeA9LR2WTwzMEm0vOqZECjMtx5nMInuPnL8qnS2lXuh+Yg0J5Q+hsZwOTgh2B
	 THAWgyOsuKEWVWDcUfctyBcmrfyvda7zcJncAh2qKffpIxCXL+qFbrRqoP41Sel6cB
	 O6+1LRSpiQ0NY59wcR/H/N/CZHJfnJWYTV4FlRCBo5eEIDtLIFYMI+Jp4Yi7JjHuwx
	 mgp5mr0JhQ7vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE82C515B0;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:33:32 +0000
Subject: [PATCH RFC net-next 7/8] net: dsa: mt7530: separate counter
 layouts through statistics operations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-mt7620-dsa-rfc-draft-20261208-v1-7-e0ae0c27901b@gmail.com>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762364; l=9523;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=9K/Ul742YBLaQj0nS4qZSBUWRBiT2UZfddgWH2qZ4vc=;
 b=2qE0sW8K13GUJVE5N2tmi26bcyfH3vpKFTu7AGA8W9nrs2SyTg+DslPboCIXv6AiCD3RcbR+l
 8uZAd+h0l9SAh3Fo5UtyFUxEHAckc7knlKTMvVW19Ee6ln6ycrKvMj1
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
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
Reply-To: dormancygrace@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

The statistics callbacks assume the MT7530 MIB layout and a one second
polling interval. Collect them in a set of operations referenced from
the chip data, and dispatch the DSA callbacks and the polling worker
through it. All existing switches use the current implementation.

No functional change intended.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/dsa/mt7530.c | 123 ++++++++++++++++++++++++++++++++++++++++++-----
 drivers/net/dsa/mt7530.h |   2 +
 2 files changed, 113 insertions(+), 12 deletions(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index c175e00326f3..4fab10e89f0f 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -26,9 +26,27 @@
 
 #include "mt7530.h"
 
-#define MT7530_STATS_POLL_INTERVAL	(1 * HZ)
+#define MT7530_STATS_POLL_INTERVAL_MS	1000
 #define MT7530_STATS_RATE_LIMIT		(HZ / 10)
 
+struct mt7530_stats_ops {
+	void (*get_strings)(struct dsa_switch *ds, int port, u32 stringset,
+			    u8 *data);
+	void (*get_ethtool_stats)(struct dsa_switch *ds, int port, u64 *data);
+	int (*get_sset_count)(struct dsa_switch *ds, int port, int sset);
+	void (*get_stats64)(struct dsa_switch *ds, int port,
+			    struct rtnl_link_stats64 *stats);
+	void (*get_eth_mac_stats)(struct dsa_switch *ds, int port,
+				  struct ethtool_eth_mac_stats *stats);
+	void (*get_eth_ctrl_stats)(struct dsa_switch *ds, int port,
+				   struct ethtool_eth_ctrl_stats *stats);
+	void (*get_rmon_stats)(struct dsa_switch *ds, int port,
+			       struct ethtool_rmon_stats *stats,
+			       const struct ethtool_rmon_hist_range **ranges);
+	void (*update)(struct mt7530_priv *priv);
+	unsigned int poll_interval_ms;
+};
+
 static struct mt753x_pcs *pcs_to_mt753x_pcs(struct phylink_pcs *pcs)
 {
 	return container_of(pcs, struct mt753x_pcs, pcs);
@@ -918,10 +936,11 @@ static void mt7530_stats_poll(struct work_struct *work)
 {
 	struct mt7530_priv *priv = container_of(work, struct mt7530_priv,
 						stats_work.work);
+	const struct mt7530_stats_ops *ops = priv->info->stats_ops;
 
-	mt7530_stats_refresh(priv);
+	ops->update(priv);
 	schedule_delayed_work(&priv->stats_work,
-			      MT7530_STATS_POLL_INTERVAL);
+			      msecs_to_jiffies(ops->poll_interval_ms));
 }
 
 static void mt7530_get_stats64(struct dsa_switch *ds, int port,
@@ -956,6 +975,78 @@ static void mt7530_get_eth_ctrl_stats(struct dsa_switch *ds, int port,
 			       &ctrl_stats->MACControlFramesReceived);
 }
 
+static const struct mt7530_stats_ops mt7530_stats_ops = {
+	.get_strings = mt7530_get_strings,
+	.get_ethtool_stats = mt7530_get_ethtool_stats,
+	.get_sset_count = mt7530_get_sset_count,
+	.get_stats64 = mt7530_get_stats64,
+	.get_eth_mac_stats = mt7530_get_eth_mac_stats,
+	.get_eth_ctrl_stats = mt7530_get_eth_ctrl_stats,
+	.get_rmon_stats = mt7530_get_rmon_stats,
+	.update = mt7530_stats_refresh,
+	.poll_interval_ms = MT7530_STATS_POLL_INTERVAL_MS,
+};
+
+static void mt753x_get_strings(struct dsa_switch *ds, int port,
+			       u32 stringset, u8 *data)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	priv->info->stats_ops->get_strings(ds, port, stringset, data);
+}
+
+static void mt753x_get_ethtool_stats(struct dsa_switch *ds, int port,
+				     u64 *data)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	priv->info->stats_ops->get_ethtool_stats(ds, port, data);
+}
+
+static int mt753x_get_sset_count(struct dsa_switch *ds, int port,
+				 int sset)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	return priv->info->stats_ops->get_sset_count(ds, port, sset);
+}
+
+static void mt753x_get_stats64(struct dsa_switch *ds, int port,
+			       struct rtnl_link_stats64 *stats)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	priv->info->stats_ops->get_stats64(ds, port, stats);
+}
+
+static void mt753x_get_eth_mac_stats(struct dsa_switch *ds, int port,
+				     struct ethtool_eth_mac_stats *stats)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	if (priv->info->stats_ops->get_eth_mac_stats)
+		priv->info->stats_ops->get_eth_mac_stats(ds, port, stats);
+}
+
+static void mt753x_get_eth_ctrl_stats(struct dsa_switch *ds, int port,
+				      struct ethtool_eth_ctrl_stats *stats)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	if (priv->info->stats_ops->get_eth_ctrl_stats)
+		priv->info->stats_ops->get_eth_ctrl_stats(ds, port, stats);
+}
+
+static void mt753x_get_rmon_stats(struct dsa_switch *ds, int port,
+				  struct ethtool_rmon_stats *stats,
+				  const struct ethtool_rmon_hist_range **ranges)
+{
+	struct mt7530_priv *priv = ds->priv;
+
+	if (priv->info->stats_ops->get_rmon_stats)
+		priv->info->stats_ops->get_rmon_stats(ds, port, stats, ranges);
+}
+
 static int
 mt7530_set_ageing_time(struct dsa_switch *ds, unsigned int msecs)
 {
@@ -3209,6 +3300,7 @@ static int
 mt753x_setup(struct dsa_switch *ds)
 {
 	struct mt7530_priv *priv = ds->priv;
+	const struct mt7530_stats_ops *ops = priv->info->stats_ops;
 	int ret = priv->info->sw_setup(ds);
 	int i;
 
@@ -3233,9 +3325,9 @@ mt753x_setup(struct dsa_switch *ds)
 		mt7530_free_mdio_irq(priv);
 
 	if (!ret && priv->bus) {
-		mt7530_stats_refresh(priv);
+		ops->update(priv);
 		schedule_delayed_work(&priv->stats_work,
-				      MT7530_STATS_POLL_INTERVAL);
+				      msecs_to_jiffies(ops->poll_interval_ms));
 	}
 
 	return ret;
@@ -3420,13 +3512,13 @@ static const struct dsa_switch_ops mt7530_switch_ops = {
 	.teardown		= mt753x_teardown,
 	.preferred_default_local_cpu_port = mt753x_preferred_default_local_cpu_port,
 	.port_change_conduit	= mt753x_port_change_conduit,
-	.get_strings		= mt7530_get_strings,
-	.get_ethtool_stats	= mt7530_get_ethtool_stats,
-	.get_sset_count		= mt7530_get_sset_count,
-	.get_eth_mac_stats	= mt7530_get_eth_mac_stats,
-	.get_rmon_stats		= mt7530_get_rmon_stats,
-	.get_eth_ctrl_stats	= mt7530_get_eth_ctrl_stats,
-	.get_stats64		= mt7530_get_stats64,
+	.get_strings		= mt753x_get_strings,
+	.get_ethtool_stats	= mt753x_get_ethtool_stats,
+	.get_sset_count		= mt753x_get_sset_count,
+	.get_eth_mac_stats	= mt753x_get_eth_mac_stats,
+	.get_rmon_stats		= mt753x_get_rmon_stats,
+	.get_eth_ctrl_stats	= mt753x_get_eth_ctrl_stats,
+	.get_stats64		= mt753x_get_stats64,
 	.set_ageing_time	= mt7530_set_ageing_time,
 	.port_enable		= mt7530_port_enable,
 	.port_disable		= mt7530_port_disable,
@@ -3470,6 +3562,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_MT7621] = {
 		.id = ID_MT7621,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3491,6 +3584,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_MT7530] = {
 		.id = ID_MT7530,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3512,6 +3606,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_MT7531] = {
 		.id = ID_MT7531,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3534,6 +3629,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_MT7988] = {
 		.id = ID_MT7988,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3555,6 +3651,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_EN7581] = {
 		.id = ID_EN7581,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3576,6 +3673,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_AN7583] = {
 		.id = ID_AN7583,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.lpi_capabilities = MAC_100FD | MAC_1000FD,
@@ -3597,6 +3695,7 @@ const struct mt753x_info mt753x_table[] = {
 	[ID_EN7528] = {
 		.id = ID_EN7528,
 		.setup_tc = mt7530_setup_tc,
+		.stats_ops = &mt7530_stats_ops,
 		.setup_mdio = mt7530_setup_mdio,
 		.phylink_mac_ops = &mt753x_phylink_mac_ops,
 		.phy_iac = MT7531_PHY_IAC,
diff --git a/drivers/net/dsa/mt7530.h b/drivers/net/dsa/mt7530.h
index 2c7fe588ebb6..d3329ee60134 100644
--- a/drivers/net/dsa/mt7530.h
+++ b/drivers/net/dsa/mt7530.h
@@ -862,6 +862,7 @@ struct mt753x_pcs {
  * @lpi_capabilities:	Speeds with supported transmit LPI
  * @pcs_ops:		Holding the pointer to the MAC PCS operations structure
  * @setup_tc:		Optional hardware traffic control operations
+ * @stats_ops:		Counter layout, readout and polling operations
  * @setup_mdio:		Register the internal MDIO bus and its interrupt source
  * @sw_setup:		Holding the handler to a device initialization
  * @phy_read_c22:	Holding the way reading PHY port using C22
@@ -882,6 +883,7 @@ struct mt753x_info {
 	u8 tag_len;
 	u8 cpu_vlan_egress;
 
+	const struct mt7530_stats_ops *stats_ops;
 	const struct phylink_mac_ops *phylink_mac_ops;
 	unsigned long lpi_capabilities;
 	const struct phylink_pcs_ops *pcs_ops;

-- 
2.53.0



