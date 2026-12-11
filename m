Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3187606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 04:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nBpS19ql;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhomPelV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Cc:To:From:
	Subject:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0R6qSBO1Zre9wLtjHA+Hf0m7Cf+SSFp/nCuLaUnyaZs=; b=nBpS19qlp37hd3HWOKJd7qurtt
	g+lBTpJB/7RV2z/ZVcmsFs8lyM6SbiYHRJTPi7N7NgnUFaD4EoV2HOY3DVfqw2usvJ2Ce6iXjLIXB
	IxWdt2VurWW0gm3qAjz3jYNo3aF74xfGyuSSHng+wKns24ZziZZa9hnEku6SkQVyThAojKyBRVlWc
	ZjVSS+JSR9xKMlrW1cIveKaft8712IatTx8oUVe74ogvK1lO0FspWI3vPulNcaK24/8F5LFKiL6Mc
	g4qfuPud0hM+9W1EQyM7MKRq+7VT+Du1zK5RB+lUK9UAs9aw+9KkLd95SVtuKXtmWaMf/39jU0uBN
	jRtWdhhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsd2-0000000HIYl-161X;
	Fri, 11 Dec 2026 04:53:08 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbscz-0000000HIY3-1nFf
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 04:53:07 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e647b688a3so148133b3a.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 20:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964784; x=1797569584; darn=lists.infradead.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0R6qSBO1Zre9wLtjHA+Hf0m7Cf+SSFp/nCuLaUnyaZs=;
        b=UhomPelVUQbXjne37+BuNQyl7ErpY4C6ayD4EeiKikmQTmtwNLtP5yRh8mCKDPDt4u
         l63zCrg6QgnihA1A4gIkdjKxyVP6qs2wforRSQm1c6rELHDmDes0kGFbdwCGimspY32K
         +97hmzxFgkYmGD6BMbyNhpUiOR+tkPsD/OcFU0IDRzWsQAXhRfW6JSuCsV/djuPSuaN4
         6FU4X2k/DNyR0AuIN4uvimblYdIToD1QJfZUiv78GBuHdSW7j5z7Q4ZXO1MT4+lQ8ODj
         BqDQ5WMEGtngAmvXkqzovuxPU5ufjhi40LTT8C8c/EUpp19/Jg8hwAmYZE6mCdDdnQnl
         ieOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964784; x=1797569584;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0R6qSBO1Zre9wLtjHA+Hf0m7Cf+SSFp/nCuLaUnyaZs=;
        b=uLPeJ+0yRiz913VGCGY8nIr5sE2S5h3L65tYcQq6QojaeTFPBd/4tGlZcc3ZA+HQBk
         Et037ZlspMkrwVUF0sUG3ki7ahXE3AZ38J/6rU9YXlmANRk2AFRVZ2mSMo4RChqJc+q6
         zT1FPEjs83o0Z0+s+bx/4pNndiFJA07YXWUvye+cK9IGdf/F3HkFET0kuDKrG3U0RsfZ
         3yDM88RusXbUE0ih+679VjMQtTiy7CE82kk8/RRMEMGHIDGJq4XM9GH/d/4yJCj3YCOD
         cDMWZCc/T0Eq5aj3d8XLYKnssZguTOiaE0N4RqP0c99WScywOeIXX178KGSaOamXz4QJ
         GaVA==
X-Forwarded-Encrypted: i=1; AL+hErHgLXSdv/reY/84sbbF0Nil3DOEiSBWoMjqgPec9XexYVtG51apTaTx0NKjXWSLtRK//EiY9CXLP9MelzdZsg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEEWHn0AcJUz03c/fJu8OzFzWNFNHWPQHhTdpUi3S+vguGpO6vJ
	B1OU6h5x5bQvK0O1feE41DPwF7cQPxGtzhSZih5LIGLKKPcugvmymCzv
X-Gm-Gg: AZFdTZeXu21pmaG+nSaoFghd223oqN6epZ3W4TuD9SPFyadZBtu11joaa5gKIUmBFsG
	Ey4oaTFLFyPSdnU0cfCvSgtU0nidEg52CaDRkhrnDKoMxnAzIIW7xIAev34EntOersSMngQiG8T
	lYda7PGnoqZh9BVn78PxEqANo0fTiNDQXC/kLBBN1E/6srruN26Mg5lmeMkmoo7USXoDLNUcXAP
	QQ33Dh5GyNOx/GzS4PhmwnnvHfJGAXj3yYrpJnuWv3i9MJzKfj4bM/Vo3SQ2aVmCMoLlSTT4swt
	f6d8jUpmJ4fKcNO82o/29x5tjwvpPdXoKx4y83JNPN6amDbBkKlc4t/rMW2a2F3xJCPN0OmH9WG
	kZULcOKkPllRNOIWUP0DP5PBJf/ElFY1FGfhm51MBpj1AW1kXSFE6A2k8gSeAQuzISoyfDjEsNr
	UmEtMKPJ9VwEcsqNcM3cNDVyVjEt41PS8dOb1mSS32P8N3GEtzeQ5B96sbsWrCFmejfJX/x3Qad
	cAt27cD3cscic23tJyatQXrNAHS25KbuJglW6I2JGYMaS4OZq00YDMd80TdNYNbFH/aJ2Vxiltx
	0EaBrlS+A0pclaQK7ETWynm2GOidBxv++56P2SDN
X-Received: by 2002:a17:90b:3892:b0:3b8:529b:b730 with SMTP id 98e67ed59e1d1-3b8c27fd96cmr380286a91.10.1796964783908;
        Thu, 10 Dec 2026 20:53:03 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1b8c9e4sm704222b3a.16.2026.12.10.20.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:53:02 -0800 (PST)
Subject: [PATCH net v2] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
From: Alex Guo <alexguo1023@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Daniel Golle <daniel@makrotopia.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
Date: Fri, 11 Dec 2026 04:52:55 +0000
Message-ID: <179696477524.2232737.1081229942572447236@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_205305_496150_7C084BF4 
X-CRM114-Status: GOOD (  21.11  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

mtk_add_mac() allocates a net_device and returns -EPROBE_DEFER from
of_get_ethdev_address() without freeing it, unlike its other error exits,
which go through the free_netdev label. In addition, mtk_probe() jumps to
err_deinit_hw when mtk_add_mac() fails, which is below err_free_dev, so
the net_devices of MACs added by earlier loop iterations are never freed.
This happens on every probe deferral, for example when the nvmem cell
with the MAC address is not ready yet.

Freeing those net_devices is not enough on its own:

- Each MAC registers a netdevice notifier embedded in its private area,
  but only mtk_unreg_dev() unregisters it. The other probe failures that
  jump to err_free_dev (IRQ requests, mtk_mdio_init(), which can also
  return -EPROBE_DEFER) skip mtk_unreg_dev(), so mtk_free_dev() frees
  net_devices whose notifier is still on the netdev chain.
- Each MAC has a phylink that points into its net_device and may be
  registered as the upstream of an SFP bus, but the driver never calls
  phylink_destroy(). Once the net_device is freed, a later SFP event
  would write to the freed memory through the stale phylink.

Make the -EPROBE_DEFER exit use the free_netdev label, and clear
eth->netdev[id] and eth->mac[id] there so that the device is not freed a
second time. Move the notifier unregistration from mtk_unreg_dev() into
mtk_free_dev() and destroy the phylink there, so that every path that
frees the net_devices, including mtk_remove() through mtk_cleanup(),
does both first. In mtk_probe(), jump to err_free_dev when mtk_add_mac()
fails.

Fixes: 1d6d537dc55d ("net: ethernet: mtk_eth_soc: handle probe deferral")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Destroy each MAC's phylink before freeing its net_device; v1 started
      freeing the earlier net_devices while their phylink, possibly bound
      to an SFP bus, stayed alive (Sashiko review).
    - Unregister the netdevice notifiers in mtk_free_dev(), so the other
      probe failures that jump to err_free_dev also drop them (Sashiko
      review). mtk_add_mac() failures now jump to err_free_dev instead of
      err_unreg_netdev.
    - v1: https://lore.kernel.org/r/179665778498.1183099.8246812044237467973@gmail.com
    
    Similar fixes:
      603ea5e7ffa7 net: ethernet: mtk_eth_soc: fix memory leak in error path (mtk_probe() error labels fixed for a resource not released on failure)
      8110437e5961 net: ethernet: mtk_eth_soc: fix resource leak in error path (same driver, same class of leak)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe094..fcb727b76b6b 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4483,8 +4483,14 @@ static int mtk_free_dev(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
+		struct mtk_mac *mac;
+
 		if (!eth->netdev[i])
 			continue;
+		mac = netdev_priv(eth->netdev[i]);
+		if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
+			unregister_netdevice_notifier(&mac->device_notifier);
+		phylink_destroy(mac->phylink);
 		free_netdev(eth->netdev[i]);
 	}
 
@@ -4502,12 +4508,8 @@ static int mtk_unreg_dev(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		struct mtk_mac *mac;
 		if (!eth->netdev[i])
 			continue;
-		mac = netdev_priv(eth->netdev[i]);
-		if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
-			unregister_netdevice_notifier(&mac->device_notifier);
 
 		if (eth->netdev[i]->reg_state != NETREG_REGISTERED)
 			continue;
@@ -4867,7 +4869,7 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 	err = of_get_ethdev_address(mac->of_node, eth->netdev[id]);
 	if (err == -EPROBE_DEFER)
-		return err;
+		goto free_netdev;
 
 	if (err) {
 		/* If the mac address is invalid, use random mac address */
@@ -5026,6 +5028,8 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 free_netdev:
 	free_netdev(eth->netdev[id]);
+	eth->netdev[id] = NULL;
+	eth->mac[id] = NULL;
 	return err;
 }
 
@@ -5288,7 +5292,7 @@ static int mtk_probe(struct platform_device *pdev)
 		err = mtk_add_mac(eth, mac_np);
 		if (err) {
 			of_node_put(mac_np);
-			goto err_deinit_hw;
+			goto err_free_dev;
 		}
 	}
 
@@ -5391,7 +5395,6 @@ static int mtk_probe(struct platform_device *pdev)
 	mtk_mdio_cleanup(eth);
 err_free_dev:
 	mtk_free_dev(eth);
-err_deinit_hw:
 	mtk_hw_deinit(eth);
 err_wed_exit:
 	mtk_wed_exit();
-- 
2.43.0


