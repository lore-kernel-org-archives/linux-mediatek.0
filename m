Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00604606A686
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 22:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XEbqZAFh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA8UHN2V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HRqDxMpFBLHIr/PwhoyM64H0ETTTp/5BGrwGXb9jvqE=; b=XEbqZAFheKj7e2v37KvbphkOP4
	wxntG3rJd84mPMoZTOYntgelnQfGoZQabgZeb2Df6A8aNPTHMqSg0b3qQW7CoBnXKA/ps5VplAcnK
	QlxYCs7hl9chRlxfIMDyu+ODiusUTYqWvgSS0JrAhuMiTtiui3r38Oya6PlZgKliXUEi0rOfrDsSE
	c+k7I+sj2/WZq0yxkzzrYnQDwxvJ2qQUpCR9QDQ5tSLFiEI1yDeEijNOsTV/RXK2fKSoPl/Opgh/u
	RCPiAhzzJBRe3ZuodWqynNUGnsXQkRemK1dh8kPQnGBtvndNr6c3uw8jjg/a9okaMLE79IMw44eMP
	r+DK9Qcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Aa-00000006UFf-0c7j;
	Wed, 30 Dec 2026 22:29:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2AY-00000006UEH-2e5q;
	Wed, 30 Dec 2026 22:29:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B978F6111B;
	Wed, 30 Dec 2026 22:29:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798669757;
	b=p+Mjo8YH/jiFRO4ivfN79IXFfpPK1h/kR3U/R0XQi2m+fCSa5GOssdsPRbqGdjxl8o1e
	 T50OgLkVv9vX5h9KR28wFhSlWRSdDS2D2BMEtHWjItJWEq1s9myl01q8LyfI3YpcHXFlT
	 2dSj5H7yEuBnDEZSFDGRuYIJvFh7qsuVLbAh7yefFvcyWzGdj8l3fxmaeSJRwjmFW+8fN
	 vHlfpe2bWdVLcD/gYhu9nScd9EhefwzVnETumUI/5OKMxv3rvMDCEZ4WAWcimnZtUXpjs
	 y7o6ZUbza6Ffa50lHWw9dXNabwRZgR8yjYBHxsIfQ0lxYyLnNn8bgF+CQPGS8R77OCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798669757;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HRqDxMpFBLHIr/PwhoyM64H0ETTTp/5BGrwGXb9jvqE=;
	b=jc3NN3RIO/pG7OUiQttG2+ULEW/JB1d6T/MavxrjXx1QrfhMWwhJdUzUdrCsdEaZidpt
	 KBuK+PMlwI0Pco1oJFeawhHkf+uMXp7iwB2GZlJE171QWfZEj6YXOJ5k+mGWKcph5SOFQ
	 iEN/mAFDMl2WFcn0EXKmrEGfRYOQvwnqxiGso3l8Vd4BFnccUCn4GWFn25OQR3kgEshz8
	 Gyfx86wTngsANZHBwEN6lcCG6bpIPgB3DuRrbA//U71aZc/FXLxYFpC6gh4JNNN5MFB87
	 FgK+XhV6qnGr3BKDAnXCxPpQrm8s1agRKkszHfubGyxE9dItCquXNW0sMaf57HxNuBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB4261F000DB;
	Wed, 30 Dec 2026 22:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798669757;
	bh=HRqDxMpFBLHIr/PwhoyM64H0ETTTp/5BGrwGXb9jvqE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aA8UHN2VK2OciFWtXssjSrsBY1slIcSEKb+Rj4tso24dngXofByjX41Vgi5k9g77T
	 7pZ48C6j9bzcgBJX05uLyCVy3L3Ke1y1SdtR2Fb7s4PBL1WQ/HZnysagxcaUe9dmhN
	 thDMzs3tGpdCGJOejic1UWgHYUkFAeva1KFaMd0ZqeV/27v+805G7Wywq/qlys/kmS
	 YrTPcgTao2gttu8+4a1ZqRJyttQd8ct855DexpDNN+IwGhw4RMDkwm6CVfnH44Pl8Q
	 soqc9qK4/AjHzdokXLor4+wayEgwxC7H3YKaMc/JkB0W4fov2cLah63uNS9NuoUx6J
	 v3/Mnohlu/T0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5922658C99;
	Wed, 30 Dec 2026 22:29:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 22:29:14 +0000
Subject: [PATCH net 1/2] net: ethernet: mtk_eth_soc: disable clocks on
 MT7628 reset failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-mtk-eth-reset-fixes-v1-1-6c2f84c7ce3a@gmail.com>
References: <20261230-mtk-eth-reset-fixes-v1-0-6c2f84c7ce3a@gmail.com>
In-Reply-To: <20261230-mtk-eth-reset-fixes-v1-0-6c2f84c7ce3a@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798669755; l=1877;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=iSb4BCUFGJ5cwCgx/gDRwEY1aYp8TrLNve3/km+Cx0I=;
 b=zUy2q/jkIxDfwA4w3CYNqaUs2bJBm6xgADWr4bxxmP/2XtZCiRkodHjHsSUav+eoUqaPcWvv4
 tHQwlaNzd89CUgcdARaI2YvVL4vmOGQLN50jsDnRbe3EhUEAgw3fuFg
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
Cc: Stefan Roese <sr@denx.de>, =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>, linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>, bpf@vger.kernel.org, Michael Lee <igvtee@gmail.com>, Piotr Kubik <piotr@kubik.pl>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

If device_reset() fails during probe, mtk_hw_init() drops the
runtime PM reference but leaves the clocks enabled. Probe skips
mtk_hw_deinit() when initialization fails.

Unwind the clocks on this path and clear MTK_HW_INIT when undoing
initialization. mtk_clk_enable() unwinds its own partial failure.
Leave clocks and runtime PM alone during a running device reset.

This came up during independent review of the MT7620 RFC. OpenAI
Codex (GPT-6) helped isolate the failure path and prepare the fix.

With stubbed PM and clock operations I injected clock enable and
reset errors into the probe path. I also checked that a failed
runtime reset keeps the original resources. I did not test these
errors on MT7628 hardware or run kernel selftests.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 2acadebb036e..d6e9f1b1f23c 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4178,7 +4178,7 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 		ret = device_reset(eth->dev);
 		if (ret) {
 			dev_err(eth->dev, "MAC reset failed!\n");
-			goto err_disable_pm;
+			goto err_disable_clks;
 		}
 
 		/* set interrupt delays based on current Net DIM sample */
@@ -4336,8 +4336,12 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 
 	return 0;
 
+err_disable_clks:
+	if (!reset)
+		mtk_clk_disable(eth);
 err_disable_pm:
 	if (!reset) {
+		clear_bit(MTK_HW_INIT, &eth->state);
 		pm_runtime_put_sync(eth->dev);
 		pm_runtime_disable(eth->dev);
 	}

-- 
2.53.0



