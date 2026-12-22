Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A522F606A33A
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 16:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C331E5FF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRBPUsAD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AA2JUPBMzuU7SUGFQ9bqgTHzJSv2B0VApr0sO9I1RM4=; b=C331E5FF/gr9C5
	5LJjJElnZCI/OlbkoAFbJMhVS1r/zznbwLhD0fhypLrj5s0AJfhsWLB4a88da4xu4hFx4l1fLhLML
	mAsmzsxvX9czRcctPIMmCqBpek7Y8u710d/OuAYqDL7rgWHCVhk35F85dY5WyQxAN54zoXOCfoPDu
	mDUa2jJx+PU30lClB3lCfZMbWj8ozjM4MUHZad0vbCiaR7PNfznicCMm2B+qW1NgLN4+jq8CWccVS
	Pa2stgnNHT+Q9RHrRSu2+EJehGieNJCI4kfdXOf2MRXZQIC+alOh2plnP0ODGqMKibkfW/1mCHYTT
	BDtPafIzG5e3wCSpEwoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2ZY-0000000B1n1-1cbj;
	Tue, 22 Dec 2026 16:18:44 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2ZK-0000000B1eF-0VPp
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 16:18:31 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso509063f8f.1
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 08:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956308; x=1798561108; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AA2JUPBMzuU7SUGFQ9bqgTHzJSv2B0VApr0sO9I1RM4=;
        b=aRBPUsADMNyJLCI2of+NjtRQRjHv8XLgTa7k/A8f+vAbNLfMsPaUofeaX8ByISVoc1
         l8CCUBY7ofirwx2yxp9/YZx+cxNFXj+P1r80mEuFDXPxChcvJc37dWjzMDx/henf/Lu2
         xxUA7+fNgSXB8PkQkfXfSAB70mzBuDfQ2iBuD+yd6Zp3py/T1hhvqQyXtz4efytXOGHj
         x72etJz2uEan9edD2d3VeebTT90axae16F7ajTHInf3utTihWeDXyyhd89ZEQPJjkyIh
         h6xIYtJ8wiFsSR0mNcQLWZ1fDIkK2huDkm9oxOmg96apgt6iOZrkPvwy3Cs/69NsiL4J
         A75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956308; x=1798561108;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AA2JUPBMzuU7SUGFQ9bqgTHzJSv2B0VApr0sO9I1RM4=;
        b=yBkTwOtaa4wCP/sNH6P/a4iwRNm1yFf8saTqu02bDSg/OxjTALrfPv+W7d4ApAPECa
         c4cy5EwQAQB5qGlaueN/xmbHOf0CDhepGmLICJY00z1BuTznpPqMtO10VZ9iNiX197z7
         kYZ8a6sHwZWOAIsshJ+SGHTVHg81+qc5oVZMiunl48GMGtBxoKhu2QkSDRpXAotGrnb+
         yrA0sDyikmtjil/84mApTOQTut3d+Zu0OtbUnJmtCsWYEVidzxCXbHqavXkyEDLGQGyr
         NnjguMM+Y9DxwGwmgP5eTt3WVnzAA6DI5AhZr4M5fLm8TrkW6J4V0kLDPdbnGUojGArY
         22uQ==
X-Forwarded-Encrypted: i=1; AL+hErGPYTKaqLPMGRoQ9SDD8BsIAjzpfoKR7kjcuMd7g0gbxGjXSxazS13LNJLV2Q6ZWCaC7F7vU+EwgQ0vORzlvg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFtB75uOqmOkYWWZeCqTQVHHKXPN7oKLu3nSV3RppUx8d8yyiF/
	yKYj4vzGEZb3kQlVlMStsafEf7H3aUa5mNm+zXxvfjsdLSh+hJkYE0k5
X-Gm-Gg: AZFdTZcYotFcUENNYXMHSuO9TVZZ4GzslHXTeJIGChJZyl+tzkRZ+f/p24hllAL/+hG
	y5eBrUMZk4uPnRopFbLxBxfDfQPJ3hs8NaQX+qAFYPhLvAZzKhgLUB0lCh5aOcYAkwpRZHvI/Lq
	uopVi5UtPN+1Y/UXq3R7daFGgs7xjGk4AOk6664+DXqccnHoP39S8CfSliETZY1sE86rTixUztr
	Ss+/qUnIYUTgy02hiLem0nQ/rxs+qn94T2J0SCSKQIKzO77qKrcaM2BA15M9D+YFp1I1qvMrwiM
	R8SXpaCh5DOMYIiZMfmIU7aaKcS+pNglPzSUYBIA5cAM/pQW5RkYi9zgoItnPVatbPzHbCLgTHc
	Aeq8FU5bdYsv4ETk88hgzcnpMOdQdG4vVgm5oMV4GmM3ogFYqPIlNPBrfMaI26+V8cbDG9LezLH
	yAeiBensg3TBVTz8sGCikqI5V2uNW4Ev1oLfb0IG8UpZF7+s6YUgUBwxQDmeRqiLPB2GMEJreUO
	JdUpC75Y+sb4vKRiZRnApjlIUQTXEWocwRecPXLC/eLTRFRSt/XSTGYq4ahHZT4D8xtRnkacHie
	s9g8SM/1MNOFuXKszDBElhnH5RXWUhjdUQaUBXbwHR4bjOa9wSoGs7XNvgHW82phdDYjVo+1axb
	c8l7bD74e0bMJWkjRQ6hjrvWFQg==
X-Received: by 2002:a05:6000:25ca:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4f00e0e01a4mr4604965f8f.42.1797956308173;
        Tue, 22 Dec 2026 08:18:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:27 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:17:59 +0100
Subject: [PATCH net-next v27 03/15] net: phylink: introduce internal
 phylink PCS handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-3-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=18461; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Ssq+KQXdrK6fRCuiNzmSvkdAUawvN++us4HnoXZhSA4=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLAV5UO6rn3tgBtUbYzVgYEmMI3u2ERkMeA0
 XahrpeSUUyJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwAAKCRCsAB0Jrb/q
 1xWxB/43BdTjDNEYMWGCOQKsTu+QQD3jf/GJOAu4Cwj7thsi6NQHHmLzVeDxc125ZkQoGGOfHCg
 PACzTgZEAQG5sPWzV6rs+ZTXDGR+TzUU5PLICGDoW/Ejbfb0HXehjUJ6sVHUpTh0230H+O0BOgZ
 26AYKoZTW0iKE4plfCJmtxMpy/MjEYXLS2iYwRiSDNNV0qPamWTX753ZKXWAIdk/nNkE5Q3qiAy
 A6EMfG5EfdxilWHgVb4ELTq+06lpXCdZHDxFyVwxLJwZUasBY/i74E5y5HAHno0v04ydHhj6ok3
 Bpn2Lmmz6zDkfJbX2VXwtwB/qgOMsam4RS7yYQ30j6xdQLE0
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081830_332237_6BCF3BB5 
X-CRM114-Status: GOOD (  36.29  )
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

Introduce internal handling of PCS for phylink. This is an alternative
way to .mac_select_pcs that moves the selection logic of the PCS entirely
to phylink with the usage of the supported_interfaces bitmap in the PCS
struct.

A MAC using internal PCS handling should provide a callback to fill
the available PCS in .fill_available_pcs in phylink_config and set
.num_possible_pcs to the number of elements in the array. The MAC should
also define a new bitmap, pcs_interfaces, in phylink_config to define
which interface modes require a dedicated PCS.

In phylink_create(), when .num_possible_pcs is nonzero, an array of PCS
pointers is allocated with .num_possible_pcs entries and
.fill_available_pcs is called with the phylink_config, the array and
its size.

The MAC will fill this array with pointers to the available PCS.

This array is then parsed and a linked list of PCS is created based on
the allocated PCS array filled by the MAC via .fill_available_pcs(),
skipping empty entries and PCS instances that are already attached.

Link each PCS to its phylink instance with rcu_assign_pointer(). Use a
global mutex to serialize the ownership check and updates across phylink
instances. Rebuild phylink's supported_interfaces from the MAC bitmap and
the PCS modes that are also set in pcs_interfaces.

Share PCS teardown between phylink_destroy() and the phylink_create()
error path. Clear the PCS associations, unlink the list entries and wait
for an RCU grace period before freeing phylink.

phylink_validate_mac_and_pcs(), phylink_major_config() and
phylink_inband_caps() are updated to support this new implementation
with the PCS list stored in phylink.

For interface modes set in pcs_interfaces, they walk the list and use
phylink_validate_pcs_interface() to find the first PCS that supports
the requested interface. phylink_major_config() fails if it cannot
find a PCS for that interface.

phylink_validate_pcs_interface() applies the same validation previously
used for a PCS returned by .mac_select_pcs. An empty supported_interfaces
bitmap in the PCS struct means that all interfaces are supported.

A MAC using the PCS list must set pcs_interfaces, .num_possible_pcs and
.fill_available_pcs together. phylink_create() returns -EINVAL if the
configuration is incomplete or if the PCS list is combined with
.mac_select_pcs.

The phylink pointer in struct phylink_pcs tracks when a PCS is attached
to a phylink instance. With internal PCS handling, the pointer stays
set while the PCS is on the list, even when another PCS is selected.

phylink_pcs_change() is also changed to verify that the PCS that triggered
a link change is the one that is currently used by the phylink instance.

The .mac_select_pcs implementation is not changed but it's expected that
every MAC driver migrates to the new implementation to later deprecate
and remove .mac_select_pcs.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 270 +++++++++++++++++++++++++++++++++++++---------
 include/linux/phylink.h   |  20 ++++
 2 files changed, 241 insertions(+), 49 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 1649b6491099..a2c0a1d177dc 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -27,6 +27,9 @@
 #include "sfp.h"
 #include "swphy.h"
 
+/* Serializes changes to PCS list ownership across phylink instances */
+static DEFINE_MUTEX(phylink_pcs_ownership_mutex);
+
 enum {
 	PHYLINK_DISABLE_STOPPED,
 	PHYLINK_DISABLE_LINK,
@@ -66,6 +69,9 @@ struct phylink {
 	/* The link configuration settings */
 	struct phylink_link_state link_config;
 
+	/* List of available PCS */
+	struct list_head pcs_list;
+
 	/*
 	 * What interface are supported by the current link.
 	 * Can change on removal or addition of new PCS.
@@ -526,20 +532,58 @@ static void phylink_validate_mask_caps(unsigned long *supported,
 	linkmode_and(state->advertising, state->advertising, mask);
 }
 
+static int phylink_validate_pcs_interface(struct phylink_pcs *pcs,
+					  phy_interface_t interface)
+{
+	/*
+	 * If PCS define an empty supported_interfaces value, assume
+	 * all interface are supported.
+	 */
+	if (phy_interface_empty(pcs->supported_interfaces))
+		return 0;
+
+	/* Ensure that this PCS supports the interface mode */
+	if (!test_bit(interface, pcs->supported_interfaces))
+		return -EINVAL;
+
+	return 0;
+}
+
+/*
+ * Use either .mac_select_pcs or the available PCS list to find a PCS
+ * for the requested interface. Skip searching the list if the MAC
+ * doesn't require a dedicated PCS for that interface.
+ */
+static struct phylink_pcs *phylink_select_pcs(struct phylink *pl,
+					      phy_interface_t interface)
+{
+	struct phylink_pcs *pcs;
+
+	if (pl->mac_ops->mac_select_pcs)
+		return pl->mac_ops->mac_select_pcs(pl->config, interface);
+
+	if (!test_bit(interface, pl->config->pcs_interfaces))
+		return NULL;
+
+	list_for_each_entry(pcs, &pl->pcs_list, list) {
+		if (!phylink_validate_pcs_interface(pcs, interface))
+			return pcs;
+	}
+
+	return ERR_PTR(-ENODEV);
+}
+
 static int phylink_validate_mac_and_pcs(struct phylink *pl,
 					unsigned long *supported,
 					struct phylink_link_state *state)
 {
-	struct phylink_pcs *pcs = NULL;
 	unsigned long capabilities;
+	struct phylink_pcs *pcs;
 	int ret;
 
-	/* Get the PCS for this interface mode */
-	if (pl->mac_ops->mac_select_pcs) {
-		pcs = pl->mac_ops->mac_select_pcs(pl->config, state->interface);
-		if (IS_ERR(pcs))
-			return PTR_ERR(pcs);
-	}
+	pcs = phylink_select_pcs(pl, state->interface);
+	if (IS_ERR(pcs))
+		return PTR_ERR(pcs);
 
 	if (pcs) {
 		/* The PCS, if present, must be setup before phylink_create()
@@ -553,13 +597,10 @@ static int phylink_validate_mac_and_pcs(struct phylink *pl,
 			return -EINVAL;
 		}
 
-		/* Ensure that this PCS supports the interface which the MAC
-		 * returned it for. It is an error for the MAC to return a PCS
-		 * that does not support the interface mode.
-		 */
-		if (!phy_interface_empty(pcs->supported_interfaces) &&
-		    !test_bit(state->interface, pcs->supported_interfaces)) {
-			phylink_err(pl, "MAC returned PCS which does not support %s\n",
+		/* Recheck PCS to handle legacy way for .mac_select_pcs */
+		ret = phylink_validate_pcs_interface(pcs, state->interface);
+		if (ret) {
+			phylink_err(pl, "selected PCS does not support %s\n",
 				    phy_modes(state->interface));
 			return -EINVAL;
 		}
@@ -966,18 +1007,13 @@ static void phylink_pcs_enable_eee(struct phylink_pcs *pcs)
 		pcs->ops->pcs_enable_eee(pcs);
 }
 
-/* Query inband for a specific interface mode, asking the MAC for the
- * PCS which will be used to handle the interface mode.
- */
+/* Query the in-band capabilities of the PCS for this interface mode. */
 static unsigned int phylink_inband_caps(struct phylink *pl,
 					 phy_interface_t interface)
 {
 	struct phylink_pcs *pcs;
 
-	if (!pl->mac_ops->mac_select_pcs)
-		return 0;
-
-	pcs = pl->mac_ops->mac_select_pcs(pl->config, interface);
+	pcs = phylink_select_pcs(pl, interface);
 	if (IS_ERR_OR_NULL(pcs))
 		return 0;
 
@@ -1250,6 +1286,12 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_rcu_wait(struct phylink *pl)
+{
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
+}
+
 static void phylink_pcs_clear_phylink(struct phylink *pl,
 				      struct phylink_pcs *pcs)
 {
@@ -1267,7 +1309,7 @@ static void phylink_pcs_clear_phylink(struct phylink *pl,
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
-	struct phylink_pcs *pcs = NULL;
+	struct phylink_pcs *pcs;
 	bool pcs_changed = false;
 	unsigned int rate_kbd;
 	int err;
@@ -1278,20 +1320,16 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 
 	pl->major_config_failed = false;
 
-	if (pl->mac_ops->mac_select_pcs) {
-		pcs = pl->mac_ops->mac_select_pcs(pl->config, state->interface);
-		if (IS_ERR(pcs)) {
-			phylink_err(pl,
-				    "mac_select_pcs unexpectedly failed: %pe\n",
-				    pcs);
-
-			pl->major_config_failed = true;
-			return;
-		}
-
-		pcs_changed = pl->pcs != pcs;
+	pcs = phylink_select_pcs(pl, state->interface);
+	if (IS_ERR(pcs)) {
+		phylink_err(pl, "failed to select PCS for %s: %pe\n",
+			    phy_modes(state->interface), pcs);
+		pl->major_config_failed = true;
+		return;
 	}
 
+	pcs_changed = pl->pcs != pcs;
+
 	phylink_pcs_neg_mode(pl, pcs, state->interface, state->advertising);
 
 	phylink_dbg(pl, "major config, active %s/%s/%s\n",
@@ -1318,12 +1356,19 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 	if (pcs_changed) {
 		phylink_pcs_disable(pl->pcs);
 
+<<<<<<< HEAD
 		phylink_pcs_clear_phylink(pl, pl->pcs);
+=======
+		if (pl->mac_ops->mac_select_pcs) {
+			if (pl->pcs)
+				phylink_pcs_clear_phylink(pl, pl->pcs);
+>>>>>>> e07bb608bd4e (net: phylink: introduce internal phylink PCS handling)
+
+			if (pcs)
+				rcu_assign_pointer(pcs->phylink, pl);
+		}
 
-		if (pcs)
-			rcu_assign_pointer(pcs->phylink, pl);
-
-		pl->pcs = pcs;
+		WRITE_ONCE(pl->pcs, pcs);
 	}
 
 	if (pl->pcs)
@@ -1940,6 +1985,58 @@ int phylink_set_fixed_link(struct phylink *pl,
 }
 EXPORT_SYMBOL_GPL(phylink_set_fixed_link);
 
+static bool phylink_add_pcs(struct phylink *pl, struct phylink_pcs *pcs)
+{
+	struct phylink *owner;
+	bool added = false;
+
+	if (!pcs)
+		return false;
+
+	mutex_lock(&phylink_pcs_ownership_mutex);
+	owner = rcu_access_pointer(pcs->phylink);
+	if (owner == pl)
+		goto out;
+
+	if (WARN(owner, "%s: PCS already attached to a phylink instance\n",
+		 __func__))
+		goto out;
+
+	list_add_tail(&pcs->list, &pl->pcs_list);
+	rcu_assign_pointer(pcs->phylink, pl);
+	added = true;
+
+out:
+	mutex_unlock(&phylink_pcs_ownership_mutex);
+	return added;
+}
+
+static int phylink_fill_available_pcs(struct phylink *pl,
+				      struct phylink_config *config)
+{
+	struct phylink_pcs **pcss;
+	int i, ret;
+
+	if (!config->num_possible_pcs)
+		return 0;
+
+	pcss = kzalloc_objs(*pcss, config->num_possible_pcs);
+	if (!pcss)
+		return -ENOMEM;
+
+	ret = config->fill_available_pcs(config, pcss, config->num_possible_pcs);
+	if (ret < 0)
+		goto out;
+
+	for (i = 0; i < config->num_possible_pcs; i++)
+		phylink_add_pcs(pl, pcss[i]);
+
+out:
+	kfree(pcss);
+
+	return ret;
+}
+
 /**
  * phylink_update_pause_state() - Update the phylink pause frame configuration
  * @pl: a pointer to a &struct phylink instance
@@ -2060,6 +2157,64 @@ void phylink_update_mac_pause_capabilities(struct phylink *pl, unsigned long mac
 }
 EXPORT_SYMBOL_GPL(phylink_update_mac_pause_capabilities);
 
+static void phylink_parse_supported_interfaces(struct phylink *pl)
+{
+	struct phylink_pcs *pcs;
+
+	/*
+	 * A mode supported by the MAC may still require a PCS. Start with
+	 * the modes that can operate without a dedicated PCS.
+	 */
+	bitmap_andnot(pl->supported_interfaces, pl->config->supported_interfaces,
+		      pl->config->pcs_interfaces, PHY_INTERFACE_MODE_MAX);
+
+	/*
+	 * Only add PCS-supported modes that phylink will select a PCS for.
+	 * Otherwise, phylink may accept a PCS-only mode and configure it without
+	 * a PCS.
+	 */
+	list_for_each_entry(pcs, &pl->pcs_list, list) {
+		DECLARE_PHY_INTERFACE_MASK(pcs_interfaces);
+
+		phy_interface_copy(pcs_interfaces, pl->config->pcs_interfaces);
+
+		if (!phy_interface_empty(pcs->supported_interfaces))
+			phy_interface_and(pcs_interfaces, pcs_interfaces,
+					  pcs->supported_interfaces);
+
+		phy_interface_or(pl->supported_interfaces,
+				 pl->supported_interfaces,
+				 pcs_interfaces);
+	}
+}
+
+static void phylink_detach_pcss(struct phylink *pl)
+{
+	struct phylink_pcs *pcs, *tmp;
+
+	mutex_lock(&pl->state_mutex);
+
+	mutex_lock(&phylink_pcs_ownership_mutex);
+	/* Remove every PCS from phylink PCS list */
+	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
+		phylink_pcs_clear_phylink(pl, pl->pcs);
+		list_del(&pcs->list);
+	}
+
+	phylink_pcs_clear_phylink(pl, pl->pcs);
+	WRITE_ONCE(pl->pcs, NULL);
+
+	mutex_unlock(&phylink_pcs_ownership_mutex);
+
+	/*
+	 * Wait for readers that may have obtained this phylink through
+	 * a PCS while phylink_major_config() was clearing the association.
+	 */
+	phylink_pcs_rcu_wait(pl);
+
+	mutex_unlock(&pl->state_mutex);
+}
+
 /**
  * phylink_create() - create a phylink instance
  * @config: a pointer to the target &struct phylink_config
@@ -2081,9 +2236,25 @@ struct phylink *phylink_create(struct phylink_config *config,
 			       phy_interface_t iface,
 			       const struct phylink_mac_ops *mac_ops)
 {
+	bool has_pcs_interfaces = !phy_interface_empty(config->pcs_interfaces);
+	bool has_pcs_callback = config->fill_available_pcs;
+	bool has_pcs_count = config->num_possible_pcs > 0;
 	struct phylink *pl;
 	int ret;
 
+	if (has_pcs_interfaces != has_pcs_callback ||
+	    has_pcs_interfaces != has_pcs_count) {
+		dev_err(config->dev,
+			"phylink: error: pcs_interfaces, num_possible_pcs and fill_available_pcs must be set together\n");
+		return ERR_PTR(-EINVAL);
+	}
+
+	if (mac_ops->mac_select_pcs && has_pcs_interfaces) {
+		dev_err(config->dev,
+			"phylink: error: either .mac_select_pcs or phylink_config  pcs_interfaces must be used\n");
+		return ERR_PTR(-EINVAL);
+	}
+
 	/* Validate the supplied configuration */
 	if (phy_interface_empty(config->supported_interfaces)) {
 		dev_err(config->dev,
@@ -2099,6 +2270,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
+	INIT_LIST_HEAD(&pl->pcs_list);
 
 	pl->config = config;
 	if (config->type == PHYLINK_NETDEV) {
@@ -2136,8 +2308,12 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
-	phy_interface_copy(pl->supported_interfaces,
-			   pl->config->supported_interfaces);
+	/* Fill the PCS list with available PCS from phylink config */
+	ret = phylink_fill_available_pcs(pl, config);
+	if (ret < 0)
+		goto free_pl;
+
+	phylink_parse_supported_interfaces(pl);
 
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
@@ -2145,7 +2321,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 
 	ret = phylink_parse_mode(pl, fwnode);
 	if (ret < 0)
-		goto free_pl;
+		goto unlink_pcs_list;
 
 	if (pl->cfg_link_an_mode == MLO_AN_FIXED) {
 		ret = phylink_parse_fixedlink(pl, fwnode);
@@ -2164,6 +2340,8 @@ struct phylink *phylink_create(struct phylink_config *config,
 release_link_gpio:
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
+unlink_pcs_list:
+	phylink_detach_pcss(pl);
 free_pl:
 	kfree(pl);
 	return ERR_PTR(ret);
@@ -2188,13 +2366,7 @@ void phylink_destroy(struct phylink *pl)
 
 	disable_work_sync(&pl->resolve);
 
-	phylink_pcs_clear_phylink(pl, pl->pcs);
-
-	/*
-	 * Wait for readers that may have obtained this phylink through
-	 * a PCS while phylink_major_config() was clearing the association.
-	 */
-	cond_synchronize_rcu(pl->pcs_rcu_state);
+	phylink_detach_pcss(pl);
 
 	kfree(pl);
 }
@@ -2664,7 +2836,7 @@ void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 	rcu_read_lock();
 
 	pl = rcu_dereference(pcs->phylink);
-	if (pl)
+	if (pl && READ_ONCE(pl->pcs) == pcs)
 		phylink_link_changed(pl, up, "pcs");
 
 	rcu_read_unlock();
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 27515d0bc57e..87bfd8775808 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -12,6 +12,7 @@ struct ethtool_cmd;
 struct fwnode_handle;
 struct net_device;
 struct phylink;
+struct phylink_pcs;
 
 enum {
 	MLO_PAUSE_NONE,
@@ -151,6 +152,8 @@ enum phylink_op_type {
  *		     if MAC link is at %MLO_AN_FIXED mode.
  * @supported_interfaces: bitmap describing which PHY_INTERFACE_MODE_xxx
  *                        are supported by the MAC/PCS.
+ * @pcs_interfaces: bitmap describing for which PHY_INTERFACE_MODE_xxx a
+ *		    dedicated PCS is required.
  * @lpi_interfaces: bitmap describing which PHY interface modes can support
  *		    LPI signalling.
  * @mac_capabilities: MAC pause/speed/duplex capabilities.
@@ -160,6 +163,14 @@ enum phylink_op_type {
  * @wol_phy_legacy: Use Wake-on-Lan with PHY even if phy_can_wakeup() is false
  * @wol_phy_speed_ctrl: Use phy speed control on suspend/resume
  * @wol_mac_support: Bitmask of MAC supported %WAKE_* options
+ * @num_possible_pcs: num of possible phylink_pcs PCS
+ * @fill_available_pcs: Callback to populate the zero-initialized array of
+ *			@num_possible_pcs PCS instances in order of preference.
+ *			Unavailable entries must be left as NULL.
+ *			Returns a negative errno on failure or a non-negative
+ *			value on success (not an entry count).
+ *			Called in a sleepable context with no guarantee
+ *			that RTNL is held.
  */
 struct phylink_config {
 	struct device *dev;
@@ -172,6 +183,7 @@ struct phylink_config {
 	void (*get_fixed_state)(struct phylink_config *config,
 				struct phylink_link_state *state);
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
+	DECLARE_PHY_INTERFACE_MASK(pcs_interfaces);
 	DECLARE_PHY_INTERFACE_MASK(lpi_interfaces);
 	unsigned long mac_capabilities;
 	unsigned long lpi_capabilities;
@@ -182,6 +194,11 @@ struct phylink_config {
 	bool wol_phy_legacy;
 	bool wol_phy_speed_ctrl;
 	u32 wol_mac_support;
+
+	unsigned int num_possible_pcs;
+	int (*fill_available_pcs)(struct phylink_config *config,
+				  struct phylink_pcs **available_pcs,
+				  unsigned int num_possible_pcs);
 };
 
 void phylink_limit_mac_speed(struct phylink_config *config, u32 max_speed);
@@ -497,6 +514,9 @@ struct phylink_pcs {
 	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
+
+	/* private: */
+	struct list_head list;
 };
 
 /**

-- 
2.55.0


