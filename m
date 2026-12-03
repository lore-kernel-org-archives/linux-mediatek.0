Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4220C606A322
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 14:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z5pt/v6z;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DDlTUoJE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RiyymjYqRMyQN794kj1rKf1R1agUda38v7hQDgzANLo=; b=Z5pt/v6zPLkwblY/h06blxrA0d
	xfNbxduYtdHSk5JIgW+dslVDPppCEkHo/0LOXD8FsTl5sLhhRtdxWB42oWAxapVoy6y6cqVaiIJK4
	fQtTweEWUg+CArqJuhtZjTTYkPAJ4+szexwwixNX1VMuDoi73ji1tvcmL1X3UrWt2/fk5mMDqLPBc
	5Ht4BOhsJX8xXI4Wi7MmKXT2oeJVvWsD/3jpLQDNGgFD4VliMzQNKXpmjHdsg+oau75pwRkE8ai0m
	9MijJr/C1oahJGWt/PyDdrmNQezGGXnRMjtKlURALSAOVklSs+JKoXTuu5aUu6wQiT0WBODnRpuC9
	63fdi97g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ893-0000000F0Me-3vsm;
	Thu, 03 Dec 2026 14:50:49 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ88x-0000000F0JQ-3oRU;
	Thu, 03 Dec 2026 14:50:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796309441;
	bh=o+HCUnwr/dohI92461154ju85yzue5j2VoHg2iXuftI=;
	h=From:Subject:Date:To:Cc:From;
	b=DDlTUoJEh3tPlBfqusSn/GWS/qTVXJP0gJJkLMMW2OJcfVFJV1SSQ04d/n19o8xFP
	 ya8eV5gEALXPKJbSATZSfXtUmiIBKNINk3meTZoMQKvJKdX/ZOzqWV4fUxCiHIv1pu
	 GHtpvgNXdjpBPB/XBpMswWIP29MLiJCWbgxBoAE3lAPhf5Iv1dNs8IoPdtKX4RsA9y
	 3BRNu3XHUtnlCJ2c6PzS6Ux1y7P+PqrR0ZxP5VO2zKPn4FaN8iWYjr2hVKilILSSul
	 zeEsOLGCziOPymhhha2cmy469513LXNH5BOJyJqGLrua71w+uG834bLYb3LPROYei6
	 Oa7IRK1+Admzw==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C856917E0883;
	Thu, 03 Dec 2026 15:50:40 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH 0/2] clk: mediatek: mt8196: Add clocks needed for Ethernet
Date: Thu, 03 Dec 2026 15:49:57 +0100
Message-Id: <20261203-mt8196-net-clocks-v1-0-c23567b55dff@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrmnClEgcrkJYSC1agYFMR2NCu
 LujLt/i/x1MoopBW+wQ5aWma8hwZQF8v4SboF6zgSpqHFU1LunsfINBEvK88mTo5TTywDV5Ysj
 dFmXU9+/Z9X/bc3gIp+8IjuMDy1lg23UAAAA=
X-Change-ID: 20261203-mt8196-net-clocks-9e5fcbc3292c
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Richard Cochran <richardcochran@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 kernel@collabora.com, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=770;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=o+HCUnwr/dohI92461154ju85yzue5j2VoHg2iXuftI=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEYHAm5NxFG/VrCd1sFsTn2Ym2uqCA87y3R5zT
 oA8DnPFIQKJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxGBwAAKCRDT67WWa7mR
 lt82D/9YURxcm5RDqhkuccHwFAQk+vJeRUnrrCoY/VyCbcXEZnKmfuhkJWxhnCUwYH4pGYwrXv1
 AcWH2JpJL4UKUq79vJZT0Ct/vdziTrh3PjGWqNNTiEwiA67n9GNw8dYezvh7pRJVkKLN/Yeqc9C
 BwubwHqacxKU03uCDf6zGyTlZpW/xKVsY26m3YXgoZN9M3e77xdW+lAmrzApi56rou0qz5yolIu
 bjIcom/6QkQsww0B8AtvPr9UCUEITh3MIAHrLAaZh/K2TuNDg9IT87NInPe3nx02FwbyR+EKq0+
 /wqyhIsGeHf6iAqHezEFAmhIV45zEej8N+iNYUtUBZmL7CZovsitvMD2lscn0WyMfci6OFS/VYX
 A5pOhHgPKbalTe51QRF24zDQ4/aW5eXmb0aTSSqSP+2womUsW7irZN4/wakzjH0oHkdrqPnUsdH
 jIlK1kcVLe+sdKTsBjKmmKYsbk8hBRFpN81qEfPKnL8Drjj7hx4l7MyvppY854ZHjmazAS5GUdL
 6BHELPbeV3S6NXPql2bI/knuRDDE8N21gt6vY/4tMDZU10TZYJ0vV0mCUAwtvcKMYysnJVtEm0l
 YD+gczF3tpaOBIaQe7ctEQ+GSISQ+hZsXsaQL+XdwoQQwpevYN55CzTEf8jqaRLD8qMZVYZlw2g
 fLysGguGSwhLkAQ==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065044_630636_12E9C763 
X-CRM114-Status: UNSURE (   7.07  )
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

Add support for the Ethernet-related clocks of the MT8196 SoC, used by
the Ethernet MAC as well as both HSGMII PHYs.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
Arnaud Ferraris (2):
      dt-bindings: clock: Add IDs for MediaTek MT8196 Ethernet clocks
      clk: mediatek: mt8196: Add clocks needed for Ethernet

 drivers/clk/mediatek/clk-mt8196-topckgen.c        | 102 ++++++++++++++++++++++
 drivers/clk/mediatek/clk-mt8196-vlpckgen.c        |   2 +
 include/dt-bindings/clock/mediatek,mt8196-clock.h |  14 +++
 3 files changed, 118 insertions(+)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261203-mt8196-net-clocks-9e5fcbc3292c

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>


