Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A78606A32C
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 14:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K56BiWXT;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KUcbLz/e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gsMCI8puro8jOxzd5Wy8EZxToXil30PrzKSNLngNakY=; b=K56BiWXTc5wZZz
	ixiG49zJf4fi/aK1lPnMxSuLwLsyBNEa4KA6AqZwhuZWoWdmbYJuVJ0fUTca+mTHLiyHjfZ3QlBP0
	k/qIB2UoOA6dFwOS5LL200QP6KaAMlo4M8pJw3NGjgsU57sjYoufPO93+Rdl9SvwpzdS3ZToNHH01
	tSEpHIEcySxTq/qZ1hm44cDBx3TDOfolxB4WE3SqbZwUYv7aLGi91e/hd220jDAukMYAHuLShIqog
	YenfvVy7mB6LD2IO50TpgwtgEGqZY3Y3Iz4+OOXFb/9nwZ9iqgcu4QufUZuaHC2I/fZ5DYs0wki80
	fkueivRwnBMu+W6esAZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7w9-0000000EyWc-0HiM;
	Thu, 03 Dec 2026 14:37:29 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7w5-0000000EyTK-1KDQ;
	Thu, 03 Dec 2026 14:37:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796308643;
	bh=1lPFWe01sr2rbl+6jqKgsa25Ypt7fYm9XOtKN67/65c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KUcbLz/ePHfQYycLmhoyTekqJImhtwbokjlvictGTIKP9Qo4qcuXdjo6VnDoonVIg
	 mUYvPJ/v54uGVT6baBO/BCA2OlVt3zMdAsicRkcBPpf1DuRBHcbt12j4+isEeDolWL
	 Ee4Wg91UXSgpUZqmDq3mErP9rMSAVbkEJ3A2P7gLLsFMLjFrk4GTBlkCk2XsLXnP0k
	 9FY+4KhXtzjxrn37Dw1npaLoYNagds62OIYmxfM2T0o2YF8+GO/vTpjChEzgpOPMIf
	 /fLLckBKhEzX7y6241MQ+9uqeuCV28flIUEeOGELHCiw65BCqEC8yfZd3hcJxzV7Y0
	 kZxhRrXL74huA==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6664017E0883;
	Thu, 03 Dec 2026 15:37:22 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 03 Dec 2026 15:37:11 +0100
Subject: [PATCH 1/2] dt-bindings: power: Add IDs for MediaTek MT8196
 Ethernet domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mt8196-net-pmdomain-v1-1-5a2afa7a2486@collabora.com>
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, kernel@collabora.com, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=912;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=1lPFWe01sr2rbl+6jqKgsa25Ypt7fYm9XOtKN67/65c=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEX6hBlj90i7x7aVAtDPe770GKgt8MIM18pv1g
 ZD2xj3srA+JAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxF+oQAKCRDT67WWa7mR
 lifwEACQatMa/A6OcYhawtvXPQ8m5s8yTSIKI25vDHNwQeu8SAFkz5UeeUgW4MVp8XAy9539v6U
 g6QBSmepPueopYxK1LgyglSoSx1JGzg5M4n9CzAKZe+FEs8fa43Lxtie1+BIeklRoLG/zh/mlAU
 FB1VkrOdORR9HrzwnOOstsVMrPtssC0ueA4NRlPwVHJDNHx6oeeXCaJB9lAmhxS3Gv0aZ/i7NEL
 udn9ofS+ZMKctWHra59SWS3NUPSEDRfVtpNPlYxLc6YFGgTxQDdxm1Z2i0cgfcFKOFRr2ylVvzz
 6f0iRw1ksiqHb67F+93ouL0YeqwmzkY+azZvZYvShE5LimLmdmxAbI/SqQEYuOsplvbUmERWNxY
 lKcOC4Q74v8t5N4tkXeI3u0kV5ie+I6DaB56V5nEQF8cIl29QTPSAVaYmvYwmmC6jDpWNcKlz7a
 PIXCMTR72eNJw2egrn7M9PrDuSkC1gz51Gd8x785BOs8Z8fT7KNR1f+DayMQJX2HAGp5lu4g0IR
 PNkHdB7uZBFpVNiQL3trg2S+gH6t/TV2LKelF+ga5bFDCLf8MsE3o3IOxdsn9DtdJ9VAYZRhug0
 w8syc75ANjOatiilsxjx5jZRDDHcReTAhh0xPS+79Y4SXkejQDOVmzaSJJ7grYANF32/rrLpRjB
 wGEAwjHlP06MLDg==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_063726_436720_6AD7636B 
X-CRM114-Status: UNSURE (   9.52  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the missing power domains for Ethernet-related IPs in MT8196.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 include/dt-bindings/power/mediatek,mt8196-power.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/power/mediatek,mt8196-power.h b/include/dt-bindings/power/mediatek,mt8196-power.h
index 085790bf81241..93c9c1833f8ae 100644
--- a/include/dt-bindings/power/mediatek,mt8196-power.h
+++ b/include/dt-bindings/power/mediatek,mt8196-power.h
@@ -25,6 +25,9 @@
 #define MT8196_POWER_DOMAIN_ADSP_TOP_DORMANT		14
 #define MT8196_POWER_DOMAIN_ADSP_INFRA			15
 #define MT8196_POWER_DOMAIN_ADSP_AO			16
+#define MT8196_POWER_DOMAIN_PERI_ETHER			17
+#define MT8196_POWER_DOMAIN_HSGMII0			18
+#define MT8196_POWER_DOMAIN_HSGMII1			19
 
 /* SCPSYS Secure Power Manager - HW Voter */
 #define MT8196_POWER_DOMAIN_MM_PROC_DORMANT		0

-- 
2.53.0


