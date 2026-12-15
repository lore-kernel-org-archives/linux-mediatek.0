Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB27606A322
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RArQYhvu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwL6ensv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wqkLxwXnvVBG9rYgVnxgXalxCDH5Livzoi5f7+sYITM=; b=RArQYhvuFTrxyJr4cmSl24YLYP
	cozpZu/ubhdJe+/fEkoYeGCVaDSzykHtXyPRralvE2S9z/GMNN1j/0JePdUMW0X8vN+7rEiMB/gCp
	hRUuIFOfPy23HcCknXmhlt2lgosU2S2rp+km1GAeUSesmA1fiZzp17EWmOc/lbdOqGSNI1sjrls95
	AxJBEL2Z6mtTRPbEqn0qxV0koGO0Ck+p/hxL9jgV6RbZ39H+5TcMrMtACyUsLwTD937KnuSQG7vSi
	2aFiuo5NWZZiPG3IlzIHnOD97j0tsv2vTwFDc4/wz3i13ufBsvq35AzjXLaVkhmTYGYqLxXXThQZZ
	zdA6p1rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdST0-0000000AbpV-0Fr1;
	Tue, 15 Dec 2026 13:21:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSSo-0000000Abmn-1XOr;
	Tue, 15 Dec 2026 13:21:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 918856243E;
	Tue, 15 Dec 2026 13:21:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797340865;
	b=1kA8hGlGpFfTvVhxUTqE0Uvvye6jVqbqLnwbx/Xan5U9r+5THFn7pGJ5Zm7lkfKS0T0M
	 C8LCKUftuWs8AU9fMyDJNYOTo4SXgiFTBBOHlJNquTYdah7HpbZeLYnJdvjKDJ192KTQQ
	 e1Q+ocnI9mqt6TT5uNsSGWcMPqdm/hREcULcA41EUtqluurOr85JgXP9Xdi93cELtuyru
	 TIRS1gsdto9HC2zmSWGumJpixy8/9HREJXbU0oplsnVgk7717jksXJqc5/+fuX0LH3pZY
	 +5NrUVxV0P6CDFBtZWbiz9SNKILLb9Ea5hXcrUgK25/v2c45hy16PDTuwRX1ggwQPYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340865;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wqkLxwXnvVBG9rYgVnxgXalxCDH5Livzoi5f7+sYITM=;
	b=InxGXZD4GhNA7qZR8wwx4arzqeKteCB8OBriSRf5u97jm2hYW8+cech8V4fgtzIDQZpQ
	 9FaYLhvmMpwrNjnDhnFFA6efEte59v23O0KGmpLB/uH2VlMdszjiH9lA0jCdzCwWtMAgN
	 15s1LMN3HfvYcg+6358m9zmxyMdX9MAa9xtccyVDFJUkSV1wX01DinT9RpbVMtYUpgtxX
	 R/HzvKJ4IJtEixNlEuGmEp8/aKhzcH0MV9QA6WVZKQkGapE96oi+UazlRx4jhkACa3UOx
	 qVpmY5WAzFX1wzlDJTs2h+UYga03vo78OZsQr/DAUhIAj69TRalY9Q7sIUF2gXw4MRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 725DB1F01565;
	Tue, 15 Dec 2026 13:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340865;
	bh=wqkLxwXnvVBG9rYgVnxgXalxCDH5Livzoi5f7+sYITM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iwL6ensvDkunWxlo0Zajz+a5DOz9lSBb3Q4Bn9+cHzAbpVJ86zw1ZrXD6T775te5d
	 LnpSRWJeB58ZammIlYqNawzUIxSrY/zB9Qnk0iJAA03QdEZvfP7f2lio7K5xTD08En
	 4BzEFTOyuTzggBu/8l1KWEvtfmveXMrK1QxS2O++exa8mFulC5wjhnLUir716fMIcU
	 GEG7ObKUZEdFoQyX6EL10BykxyuOuA03B/8KXmSLOAbOJbn98nE5zGn6m+WVOI+Qyn
	 Yk3y+1KxI+aSLq8k6Hyz0Oxibz05ffSRDvoy1XqiPkoSkdafnqiiMy2pLaV0MwGiqG
	 RhtA1wDP2EqAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BFD4C54160;
	Tue, 15 Dec 2026 13:21:02 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 13:20:57 +0000
Subject: [PATCH net] net: dsa: mt7530: refresh port isolation when joining
 a bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBSE4VeRWTeQRLz1VYoLNSd6ShtLTiwF8
 d2b1uV8A/8OocgkuBY7Ir1ZeA15mEuBVyTPn/93Q6CE/kTZxjtNKTOQZVqGMJNi9wOrbW2sqdQ
 zNVWpFcv6GFJuKt2ZlrT3rhsdjuMLKNQ1g3kAAAA=
X-Change-ID: 20261215-mt7530-isolation-0918e0ffd9bd
To: "Chester A. Unal" <chester.a.unal@arinc9.com>, 
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, 
 Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Wojciech Drewek <wojciech.drewek@intel.com>, 
 Matthias Schiffer <mschiffer@universe-factory.net>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340862; l=3059;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=wNZZZO2g1KDAfScL5vBs2tgEUMETMT8dvfOnl4X3FH4=;
 b=a9gQUQxLJTDnrH0VeeglLZVoahEgidgnahUR5DbhJFF2Yq0vdNoHY+mBW+yz26y2lNI/VsHPL
 cjQbpY+7nSPD/JjINejdynTt6jVS+iPugb/Y1E+gZ1d1Gz8SfXOlBoU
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

After two isolated ports leave a bridge, their cached isolation
flags survive. Enslaving them again with default bridge port flags
still leaves each peer out of the other's forwarding matrix. DSA
does not include BR_ISOLATED in the flags it inherits or clears.

Read the bridge port flag on join before computing membership. This
also handles a port that is already isolated when offload starts.
Clear the cached flag on leave and update it under reg_mutex together
with the port matrix.

I found this while reviewing the MT7620 DSA RFC with OpenAI Codex
(GPT-6), which also helped implement and test the fix. In a local
KUnit test in QEMU I attached two netdevs to a Linux bridge, called
the driver callbacks to isolate both, detached them and rejoined
with isolation off. With an in-memory regmap, both masks contained
only the CPU port before the fix. With the fix they also included
the peer, even after cycling port enablement.

I tested the same transitions on a WE826-T2 with the MT7620 RFC
stack. I did not run networking selftests or test a discrete MT7530
or MT7531.

Fixes: 3d49ee2127c2 ("net: dsa: mt7530: add support for bridge port isolation")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/dsa/mt7530.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index d5a199293f78..9cc3032bc5fa 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -1539,9 +1539,8 @@ mt7530_port_bridge_flags(struct dsa_switch *ds, int port,
 		struct dsa_port *dp = dsa_to_port(ds, port);
 		struct net_device *bridge_dev = dsa_port_bridge_dev_get(dp);
 
-		priv->ports[port].isolated = !!(flags.val & BR_ISOLATED);
-
 		mutex_lock(&priv->reg_mutex);
+		priv->ports[port].isolated = !!(flags.val & BR_ISOLATED);
 		mt7530_update_port_member(priv, port, bridge_dev, true);
 		mutex_unlock(&priv->reg_mutex);
 	}
@@ -1554,10 +1553,13 @@ mt7530_port_bridge_join(struct dsa_switch *ds, int port,
 			struct dsa_bridge bridge, bool *tx_fwd_offload,
 			struct netlink_ext_ack *extack)
 {
+	struct dsa_port *dp = dsa_to_port(ds, port);
+	struct net_device *brport = dsa_port_to_bridge_port(dp);
 	struct mt7530_priv *priv = ds->priv;
 
 	mutex_lock(&priv->reg_mutex);
 
+	priv->ports[port].isolated = br_port_flag_is_set(brport, BR_ISOLATED);
 	mt7530_update_port_member(priv, port, bridge.dev, true);
 
 	/* Set to fallback mode for independent VLAN learning */
@@ -1712,6 +1714,7 @@ mt7530_port_bridge_leave(struct dsa_switch *ds, int port,
 	mutex_lock(&priv->reg_mutex);
 
 	mt7530_update_port_member(priv, port, bridge.dev, false);
+	priv->ports[port].isolated = false;
 
 	/* When a port is removed from the bridge, the port would be set up
 	 * back to the default as is at initial boot which is a VLAN-unaware

---
base-commit: eb71efcafb3c9422025a4c79fcb55afabd859e15
change-id: 20261215-mt7530-isolation-0918e0ffd9bd

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>



