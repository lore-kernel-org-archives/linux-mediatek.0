Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180EA606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 09:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PI9b+G8u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNHN/fsr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7+1n6gaOT3PQxVQcOBBgmca8QDeG9k9LjpQAvxtHUwU=; b=PI9b+G8uqnJTJ4RZPZASiB0Ciy
	OlEsMI875IHdlI/5rCczZ5y7qMYWTp74YgKLz5XrY/v/8retF0GBWCovnoFTRuNvsCHW5yjyZVZQw
	HDyOJVBjfctYzyOaya7A1VQWQDWsvp3BJB7ZOzct+O3nBzILd+4simoCqfSujFoyioGeIxBHd2IFe
	off3c4YOju8j8LOiovzya7RI7pVivDkVSg/V8O3a0kidgw0LGWS4yxQ1N+A0/CkBDSfzqwJs16YzD
	R37EBkIkaySIFcjvcSZh/Aavwa+4gemaS5MVpJvxnZxfODE/Cs80JATZ02vBNFw+91wiIgWRIqf4L
	yrPTTi3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCAk-0000000764F-3Rmn;
	Thu, 31 Dec 2026 09:10:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCAY-000000075yL-0OoO;
	Thu, 31 Dec 2026 09:09:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C4A06128C;
	Thu, 31 Dec 2026 09:09:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798708196;
	b=PDdvyKiuqPUefAYKZkS3l5/tyhoD/yRpKDS1H+6xk4sQlRASwaCfTb6P+zncf+/U+CwB
	 Vzuxj6izmE2ZMAVSzUm6sqp1qYFT+hNDrjV1m4okzJ9I78qo0fPnGU8SsKinVr0A6/2dG
	 vTaAtlPRAQ8e/N+Ed/cm5vaHWXhhVHkzDVKZP79rNqn0G+s4crAlVJDA1hmnbqGERj4Vm
	 MMDE4vw6nJcZsmw8MfTRfH8OE2z//F5Ah+KC/4vLQoAGjHS2ne8OFChs1f5iTXo/INnof
	 Ka1G1/W9jkv1sjxSLAMibiUe5UhP5OACMWZEkz2iB2CKSKE4ei2n58nzzUCtpEzQmQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798708196;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7+1n6gaOT3PQxVQcOBBgmca8QDeG9k9LjpQAvxtHUwU=;
	b=OTCtEVfKCsCbN7/Lz8pkqlOuNMq6uX2Kmw0HVQIY8coJ/bmQGCAoxLSCPkAolRPEXBaJ
	 C3/S+kDhDd010do4hLxpQ8JBKPAA9Yzl1EdKer1wlltas/iRsZjihTjSlJniFJBsFa9L0
	 89/ag0UriVN5fr7HAaotE47CPH+NdvVM1oCGTY5nADpjgrUzLAijpuaJIox8KiGE8Fuk4
	 vR8GZ8ZmJeXyKiVTYVppuZtETEnLkXysxwqooWQCJy+cf3/W2WpM9TY2d9o+6PhdFUnyf
	 PbwAvFBhu1ZUfA4BcWrHgCoKdYGgArQl3MUSdQN0K8QVQwcR92Z1ahLROZyj3jt/Cfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4363F1F000DC;
	Thu, 31 Dec 2026 09:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708196;
	bh=7+1n6gaOT3PQxVQcOBBgmca8QDeG9k9LjpQAvxtHUwU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dNHN/fsri7NCOXpXEq/Caq02hTeLVWVWV5K+oFFf4tY4s1bmqD8DTaEIwAae7SAL2
	 ynpt85GbKphyn8U3U9fulRVaN7S9Ray59izaGmURC768aQZUeAeELIR+SmP+UQSw9v
	 HjfEPKah9F5Gpho6119Ttbg8VBWmji1LqDJ8Hm2tGkJcsKbaYxs9LrWcU8sy7SmxFs
	 2JrC7KkPrD3TUYuBJwZ01YOttSw/WxhHdtD24EBKp0oQTFXKIrrhJYWYahcPWq+KD0
	 aQuCgj+BZIPJHsDyepyrzsaOAa8Vi90vUEZXeU6DSbbwPTY5l1e6IW9sYOxP4vpVdd
	 Xt0tqx5IidU6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1F9358E04;
	Thu, 31 Dec 2026 09:09:55 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 09:09:53 +0000
Subject: [PATCH net 1/2] net: dsa: mt7530: select the token bucket mode on
 MT7531
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-mt7530-tbf-net-v1-1-782ad4fb1fc8@gmail.com>
References: <20261231-mt7530-tbf-net-v1-0-782ad4fb1fc8@gmail.com>
In-Reply-To: <20261231-mt7530-tbf-net-v1-0-782ad4fb1fc8@gmail.com>
To: "Chester A. Unal" <chester.a.unal@arinc9.com>, 
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, 
 Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798708194; l=3200;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=ojJ2reQa0bx2SP1N7QJ2e0gW3Z4ELPdZU9UvDU3I3sc=;
 b=MG9vNEprVOaKNBEtpM8AmDfyK+cwCV2RUSflB7BcRMtX7AYMYWzYsnrBy5FLJFeQV7+NDI7BG
 b9Xp4xrYAyrDLBlwyu2ahuorBvkbWIX05f8wUD8dVkv8sv/I8YJHM+1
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

The TBF offload programs the egress rate limit register with the
token bucket mode bit of MT7530, bit 7. MT7531 selects the mode with
bit 14, and without it the port shapes to a rate that does not depend
on the configured one.

Set bit 14 instead of bit 7 on MT7531 and on the switch of MT7988.
The MediaTek switch utility builds the value this way for both.

Tested on a ZBT-Z8102AX (MT7981B with MT7531AE) with iperf3 through
lan1 at 1 Gbit/s, on net/main with and without this patch.
UDP is 1400 byte datagrams offered at 600 Mbit/s, rates in Mbit/s:

             before                    after
  tbf rate   register     TCP    UDP   register     TCP    UDP
  none       0x00000000   578    596   0x00000000   650    595
  50mbit     0x061a828f   13.4   13.7  0x061ac20f   46.7   47.7
  100mbit    0x0c35828f   13.4   13.7  0x0c35c20f   93.5   95.4
  deleted    0x0000078f   582          0x0000470f   622

The TCP rate without a limit is bound by the CPU and varies between
runs. More rates were measured with the patch on top of 52ea7895c5:

  tbf rate   register     TCP    UDP
  1mbit      0x001fc70f   0.94   0.96
  20mbit     0x0271c20f   18.9   19.1
  500mbit    0x3d09c20f   471    476

The rates are those of the payload. With the headers, the FCS, the
preamble and the inter-frame gap, 100mbit comes to about 99.8 Mbit/s
on the wire, both for 1400 byte and for 158 byte datagrams.

MT7988 is changed on the strength of the vendor utility alone and was
not run. The value written on MT7530, MT7621, EN7581, AN7583 and
EN7528 stays as it was; none of these was run either.

Claude (Fable 5.2) assisted with the analysis and the changelog.

Fixes: 2e570cd187e3 ("net: dsa: mt7530: Add TBF qdisc offload support")
Cc: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/dsa/mt7530.c | 3 +++
 drivers/net/dsa/mt7530.h | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index 75a5fbfe2ca2..07c4751566d9 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -3358,6 +3358,9 @@ static int mt753x_tc_setup_qdisc_tbf(struct dsa_switch *ds, int port,
 		      FIELD_PREP(ERLCR_EXP_MASK, tick) |
 		      ERLCR_TBF_MODE_MASK |
 		      FIELD_PREP(ERLCR_MANT_MASK, 0xf);
+		/* MT7531 selects the token bucket with another bit. */
+		if (priv->id == ID_MT7531 || priv->id == ID_MT7988)
+			val ^= ERLCR_TBF_MODE_MASK | MT7531_ERLCR_TBF_MODE;
 		regmap_write(priv->regmap, MT753X_ERLCR_P(port), val);
 		break;
 	}
diff --git a/drivers/net/dsa/mt7530.h b/drivers/net/dsa/mt7530.h
index 2bbbe617b52e..fd87a15e216a 100644
--- a/drivers/net/dsa/mt7530.h
+++ b/drivers/net/dsa/mt7530.h
@@ -260,6 +260,8 @@ enum mt7530_vlan_egress_attr {
 #define MT753X_ERLCR_P(x)		(0x1040 + ((x) * 0x100))
 #define  ERLCR_CIR_MASK			GENMASK(31, 16)
 #define  ERLCR_EN_MASK			BIT(15)
+/* Token bucket mode of MT7531 and of the MT7988 switch */
+#define  MT7531_ERLCR_TBF_MODE		BIT(14)
 #define  ERLCR_EXP_MASK			GENMASK(11, 8)
 #define  ERLCR_TBF_MODE_MASK		BIT(7)
 #define  ERLCR_MANT_MASK		GENMASK(6, 0)

-- 
2.53.0



