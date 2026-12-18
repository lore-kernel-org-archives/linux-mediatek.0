Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCC6606A691
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4snC2kPx;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Q0dWH5Vu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4avm5vT8/b9LqKluWdmkODjvQEeL53wrk/k/9cMCSPk=; b=4snC2kPxkQyFBA
	mCkhIQmxk5yDzKc72PkfOkMlTgm64gT2bo9/1OyDBspKW4yVawb06AcC7WZ35SG4aSTVgRp5L4TF+
	OCTQN2RqAuFY4LpStUXsADEzx9bYIC+T9FKQqGSTtQ5fCPfC99cQ1FSZCd1eLMa+t2C83X+Xoi5g3
	/ARawHWIfD0sMm+RQo+w45uneFqSTgfFDEgvjJ7IqcBJKgjSMm5PGAYX8k6bWbtk7ati4fiw/d+Ht
	YvEP6qZrvYb6GxOO5qhwf01LdPdBaIXGU2QyRsbzLpLlRN5PXwLsqYtHftPyW8C9EaygH9tNBAXjf
	m/qsU5d7MyC1gXx+Mg/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTC7-00000001ZcP-4Azd;
	Fri, 18 Dec 2026 08:20:04 +0000
Received: from mail-106119.protonmail.ch ([79.135.106.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTC3-00000001Zb6-41xN
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 08:20:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797581997; x=1797841197;
	bh=4avm5vT8/b9LqKluWdmkODjvQEeL53wrk/k/9cMCSPk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Q0dWH5VuUDx1BqVFaMAzCKQ7LA+n4Jmh1pfxid0VG5rNbJMYeB1TnwwGKFVOu+2j3
	 QekjlHbi6J7hf+uqn7/bKW8+P09XT0Y/nkXosbH9h24H6uZEayunZB93cyWPy//Q3Z
	 hfRXnrLfxNaJQ+kdxkUJ9+nwqt2zdBb27AcFkLW2uf1Tqv5Lv5CXE9sOq3uq4LW5x1
	 rHs4qIJBzoV2KLyPmuTA/T+yymPVN8b8N1CbfDT44F5+lRsnWl5VVWqxhNZb4Iw0FA
	 n/GtR6cpOJQqdPOeKRH43PzZtmx53NWL1cQmSZCHMpNk4YW+PeBzTl/JQBpRdRwyV0
	 3yAWxIGqd46mQ==
Date: Fri, 18 Dec 2026 08:19:52 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: mediatek: add MT6835 SoC
Message-ID: <16euj0M1XzkXdYNR4t6ozjX0xtlSXQLDYELFZj3JOQKjkNddw2SOk_KIL6Fd8j_kv4X_obPuDderOLUXFsmsQJS5Cle03Raaq60CdSpr4j0=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-5-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-5-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ff44c113c9b045b83529da5f3c0f8fe73bd28c54
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_002000_154205_75F4D28C 
X-CRM114-Status: GOOD (  11.69  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>=20
> Add the initial devicetree for the MediaTek MT6835 (Dimensity 6300, also
> sold as MT8755), an octa-core SoC with six Cortex-A55 and two Cortex-A76
> cores in a single DynamIQ cluster.
>=20

...

> diff --git a/arch/arm64/boot/dts/mediatek/mt6835.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt6835.dtsi
> new file mode 100644
> index 000000000000..a3e57f5e4df7
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6835.dtsi
> @@ -0,0 +1,426 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * MediaTek MT6835 (Dimensity 6300, also sold as MT8755) SoC.

Including every rebranding would make this comment grow over time.
Drop.

> + *
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +#include <dt-bindings/interrupt-controller/arm-gic.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +
> +/ {
> +=09compatible =3D "mediatek,mt6835";
> +=09interrupt-parent =3D <&gic>;
> +=09#address-cells =3D <2>;
> +=09#size-cells =3D <2>;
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

> +=09=09=09cpu-idle-states =3D <&cpu_off_l &cluster_off_l>;
> +=09=09=09i-cache-size =3D <32768>;
> +=09=09=09i-cache-line-size =3D <64>;
> +=09=09=09i-cache-sets =3D <128>;
> +=09=09=09d-cache-size =3D <32768>;
> +=09=09=09d-cache-line-size =3D <64>;
> +=09=09=09d-cache-sets =3D <128>;
> +=09=09=09next-level-cache =3D <&l2_0>;
> +=09=09=09performance-domains =3D <&performance 0>;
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

> +=09soc {
> +=09=09compatible =3D "simple-bus";
> +=09=09#address-cells =3D <2>;
> +=09=09#size-cells =3D <2>;
> +=09=09ranges;
> +
> +=09=09/*
> +=09=09 * CPU DVFS is managed by the MCUPM firmware started by the
> +=09=09 * bootloader; its frequency tables live in this SRAM.
> +=09=09 */

Isn't this obvious?

> +=09=09performance: performance-controller@11bc10 {
> +=09=09=09compatible =3D "mediatek,cpufreq-hw";
> +=09=09=09reg =3D <0 0x0011bc10 0 0x120>, <0 0x0011bd30 0 0x120>;
> +=09=09=09#performance-domain-cells =3D <1>;
> +=09=09};

...

> +=09=09/* Broadcast timer when CPUs enter idle states with local-timer-st=
op. */

Isn't this obvious?

> +=09=09systimer: timer@1c011000 {
> +=09=09=09compatible =3D "mediatek,mt6835-timer", "mediatek,mt6765-timer"=
;
> +=09=09=09reg =3D <0 0x1c011000 0 0x1000>;
> +=09=09=09interrupts =3D <GIC_SPI 249 IRQ_TYPE_LEVEL_HIGH 0>;
> +=09=09=09clocks =3D <&clk13m>;
> +=09=09};
> +=09};

Best regards,
Roman

