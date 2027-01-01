Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E10606A688
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 13:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UaTnLdvy;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=edEkj67w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PdGcrCJiu+cGwfeBjPDrCUW17jPc1NSIF9oe9LE/bGo=; b=UaTnLdvyQEuy4+
	NM3xJtrB470n69rasTclbzaRtvZHo6h2aLxrF0E+cf5rXuUdn6i3l492CxisbU1gu/gDxKUujC7NJ
	x4ld25rjpIwRH56wXaOpQvBUWuPmTnQkexlnackjCKvtR42zyx77E9WqJ15vN7W2eT/BE+69X1zd5
	YIxUg1zno9cFSEV0d2x0y7WbgRN8mNwpBosGj1GEv1yqTEM1Yuw/QBpbcWyiplnINDQ0F8DNzMQ/D
	7LLIu1I5xFPiWR5qJ4R266Sb0fIpB8RE/ilY2hyECBM+39fBANyBSgRcEJKHrhHFoqzALrtq0Btxh
	zO+4EGVKOUy9iLr3Ao2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcxn-00000001XpO-0p2F;
	Fri, 01 Jan 2027 13:46:35 +0000
Received: from mail-4316.protonmail.ch ([185.70.43.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcxl-00000001Xou-1gKq;
	Fri, 01 Jan 2027 13:46:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798811190; x=1799070390;
	bh=PdGcrCJiu+cGwfeBjPDrCUW17jPc1NSIF9oe9LE/bGo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=edEkj67wEOjMT884Bq0UWlkiMP/zhYruL++idXgIJM+rpUUGLyIp9fOe4lgDyGVi5
	 g7RxX6gt/Rhpek+S2lHT+F6OVB5YBcoIKd4uOdx7VSz5yt8FW6b6vvWZSzfaTy+QXx
	 pkp+DM9+EshJ3ZV1I850bsbJzqaQrRN/cTMekebr57l0HarYF48k9b8TOPd7mrpZfc
	 WidBwNSev7H2SMGIdmF6Fwz4ff4tZFUQPQ2p2XfqEdB5Yb7+VqA0YtwMTLN4n8FDQG
	 g5iyeGdTG85/eFAveg+ryw2IOvXjZINDVKeGXew7nlUFSEh5XKL1mTZs0dEb4GBvYM
	 W6Yc3PXtvsdyg==
Date: Fri, 01 Jan 2027 13:46:26 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Arseniy Velikanov <me@adomerle.pw>, Matthias Brugger <matthias.bgg@gmail.com>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 6/8] arm64: dts: mediatek: Add initial MT6789 support
Message-ID: <TZrxrWZiL_if6vXWTchMe30c6i7zAkdTvfxeKrM8a5P4AgUNvdCadc6u-mqpocTy7qDptasHsc8EXgrKOCjJvElaCSXN0CCqRxvGEFuyMGc=@protonmail.com>
In-Reply-To: <20261231-mt6789-initial-v1-6-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi> <20261231-mt6789-initial-v1-6-285a59087049@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 2f9866e09ed3b8e5711dc6678cf0695747d3ae75
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_054633_592039_2B58C877 
X-CRM114-Status: GOOD (  11.14  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, January 1st, 2027 at 3:01 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

...

> diff --git a/arch/arm64/boot/dts/mediatek/mt6789.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt6789.dtsi
> new file mode 100644
> index 000000000000..96a5378586d1
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6789.dtsi
> @@ -0,0 +1,434 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * MediaTek MT6789

What's the point of this comment?

> + * Copyright (c) 2025 Arseniy Velikanov <me@adomerle.pw>
> + * Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi>
> + */
> +
> +#include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +/ {
> +=09#address-cells =3D <2>;
> +=09#size-cells =3D <2>;
> +=09interrupt-parent =3D <&gic>;
> +
> +=09clk13m: clock-13000000 {
> +=09=09compatible =3D "fixed-factor-clock";
> +=09=09#clock-cells =3D <0>;
> +=09=09clocks =3D <&clk26m>;
> +=09=09clock-div =3D <2>;
> +=09=09clock-mult =3D <1>;
> +=09};
> +
> +=09clk26m: clock-26000000 {
> +=09=09compatible =3D "fixed-clock";
> +=09=09#clock-cells =3D <0>;
> +=09=09clock-frequency =3D <26000000>;
> +=09};
> +
> +=09cpus {
> +=09=09#address-cells =3D <1>;
> +=09=09#size-cells =3D <0>;
> +
> +=09=09cpu0: cpu@0 {
> +=09=09=09device_type =3D "cpu";
> +=09=09=09compatible =3D "arm,cortex-a55";
> +=09=09=09reg =3D <0x000>;
> +=09=09=09enable-method =3D "psci";
> +=09=09=09capacity-dmips-mhz =3D <383>;

No dynamic-power-coefficient?

> +=09=09=09cpu-idle-states =3D <&cpuoff_l>, <&clusteroff_l>;
> +=09=09=09i-cache-size =3D <32768>;
> +=09=09=09i-cache-line-size =3D <64>;
> +=09=09=09i-cache-sets =3D <128>;
> +=09=09=09d-cache-size =3D <32768>;
> +=09=09=09d-cache-line-size =3D <64>;
> +=09=09=09d-cache-sets =3D <128>;
> +=09=09=09next-level-cache =3D <&l2_0>;
> +=09=09=09#cooling-cells =3D <2>;
> +
> +=09=09=09l2_0: l2-cache {
> +=09=09=09=09compatible =3D "cache";
> +=09=09=09=09cache-level =3D <2>;
> +=09=09=09=09cache-size =3D <131072>;
> +=09=09=09=09cache-line-size =3D <64>;
> +=09=09=09=09cache-sets =3D <512>;
> +=09=09=09=09cache-unified;
> +=09=09=09=09next-level-cache =3D <&l3_0>;
> +=09=09=09};
> +=09=09};

...

> +=09=09idle-states {
> +=09=09=09entry-method =3D "psci";
> +
> +=09=09=09/* Idle requires the platform low-power firmware handoff. */
> +=09=09=09clusteroff_b: cluster-off-b {
> +=09=09=09=09compatible =3D "arm,idle-state";
> +=09=09=09=09entry-latency-us =3D <100>;
> +=09=09=09=09exit-latency-us =3D <250>;
> +=09=09=09=09local-timer-stop;
> +=09=09=09=09min-residency-us =3D <1900>;
> +=09=09=09=09arm,psci-suspend-param =3D <0x01010102>;
> +
> +=09=09=09=09status =3D "disabled";
> +=09=09=09};
> +
> +=09=09=09clusteroff_l: cluster-off-l {
> +=09=09=09=09compatible =3D "arm,idle-state";
> +=09=09=09=09entry-latency-us =3D <100>;
> +=09=09=09=09exit-latency-us =3D <250>;
> +=09=09=09=09local-timer-stop;
> +=09=09=09=09min-residency-us =3D <2100>;
> +=09=09=09=09arm,psci-suspend-param =3D <0x01010101>;
> +
> +=09=09=09=09status =3D "disabled";
> +=09=09=09};
> +
> +=09=09=09cpuoff_b: cpu-off-b {
> +=09=09=09=09compatible =3D "arm,idle-state";
> +=09=09=09=09entry-latency-us =3D <50>;
> +=09=09=09=09exit-latency-us =3D <100>;
> +=09=09=09=09local-timer-stop;
> +=09=09=09=09min-residency-us =3D <1400>;
> +=09=09=09=09arm,psci-suspend-param =3D <0x00010002>;
> +
> +=09=09=09=09status =3D "disabled";
> +=09=09=09};
> +
> +=09=09=09cpuoff_l: cpu-off-l {
> +=09=09=09=09compatible =3D "arm,idle-state";
> +=09=09=09=09entry-latency-us =3D <50>;
> +=09=09=09=09exit-latency-us =3D <100>;
> +=09=09=09=09local-timer-stop;
> +=09=09=09=09min-residency-us =3D <1600>;
> +=09=09=09=09arm,psci-suspend-param =3D <0x00010001>;
> +
> +=09=09=09=09status =3D "disabled";
> +=09=09=09};
> +=09=09};

Were these idle states actually tested on any board? If they're disabled
because stock firmware breaks with them, then drop, unless you're using
proper TF-A and not stock blobs which barely work outside of their
downstream.

Best regards,
Roman

