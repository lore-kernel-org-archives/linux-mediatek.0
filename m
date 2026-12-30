Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081CC606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 12:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=THuP9azO;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=JybGuFrU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fv/3IEAWvR6CbGnfGI+eNzOSyf49+NKGVI6yv5G96gw=; b=THuP9azOkTdrbL
	BuwzwpNPT4VcozcsOknDOcyd2fIWgXp0yJvEjc5gJl5ylROwKH8GYFiQDdxN3z9QERGz4O1chm64C
	DpAZxKVbSyjDOqP7V/Z/JlQoudHkKSZ2c5WbbzRHCO8Yyr4/DLYV6FCdWC4Gyr/Kqdr4CVtKtXjNB
	z3ybBTar+p4QhRfZgFGcE5uNOO7/GabLpC9/4NGZJ1DeeIaaS27BNy8T+UILP/1/dHs7D41znUVx/
	5P7sDSAUwy6lK99cxkG8eFH/X8wq9bI4pTYT86KEWPCKP932E86pWkliQi7SRk+6ZKWwbkcdmsiKe
	VL/JTnSZmkrI8mQQ2kRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiszY-00000005dHn-2eu7;
	Wed, 30 Dec 2026 12:41:20 +0000
Received: from mail-24416.protonmail.ch ([109.224.244.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiszV-00000005dHG-21Pa;
	Wed, 30 Dec 2026 12:41:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798634469; x=1798893669;
	bh=fv/3IEAWvR6CbGnfGI+eNzOSyf49+NKGVI6yv5G96gw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JybGuFrUkm6sk2Mer1y7YASczyAxjryWP0ZNaA/bHzxW33OzeaTXoUk5XTsGc8toN
	 +sthtad7wtmM+N1YRs6gQwyxhtOKJLgDoxfEctudthGZdC94BjSKsUTENSzpu19OTX
	 o1oUKFxdZNuECAXONog4l2WDJ6bpEiK4kt1vZcge5vVj2v0PbGDLDBBTWU9Dtb2pCn
	 3OaD47F5j9RNVcx7/r/YNkoyiRhTm8kDUfwJU7mswyp5ey/rccu2g6yE+V7hdMEqjf
	 PAZCj0ecTO1uELCjaemF5/TuvQq9K74yURVjstjQEUTGW4SRLfub45iBXU3GAI4kpS
	 mBme2EIhXCXHQ==
Date: Wed, 30 Dec 2026 12:41:05 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, ChiYuan Huang <cy_huang@richtek.com>, Andy Shevchenko <andy.shevchenko@gmail.com>, ChiaEn Wu <chiaen_wu@richtek.com>, mfd@lists.linux.dev, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Message-ID: <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com>
In-Reply-To: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 0002f3b093bbc1893c08c455608b39f08bc26d8d
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_044117_700577_A742B81B 
X-CRM114-Status: GOOD (  20.22  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wednesday, December 30th, 2026 at 10:46 AM, Erik Inkinen <erik.inkinen@e=
rikinkinen.fi> wrote:

> Dear Maintainers,
>=20
> Please consider this two-patch series for inclusion in the MFD tree
> following Devicetree review.

FWIW the dt-bindings patch doesn't have proper To: recipients.

> The Volla Phone and Volla Phone X use the MT6370 to drive the rear
> camera flash.

Are you sure the chip is physically present on the board? Some devices
from this era have mt6370 in the downstream DT, but it's a leftover or
some kind of reference design.

> Neither board has LEDs connected to the separate
> indicator outputs. Omitting the indicator node causes both device
> trees to fail validation. At boot, the MFD core also registers an
> indicator device without any LED outputs, causing the RGB driver to
> fail with -EINVAL.
>=20
> The first patch makes the indicator node optional. The second limits
> registration to boards with an available, compatible child node.
> Neither patch changes how the camera flash is registered.

What happens when board A has the charger unwired, board B has the
flashlight disconnected, and so on? I don't think it's a good idea to
create separate array for each device.

Perhaps, add mt6370.dtsi like most PMICs do, include it in your board,
but use status =3D "disabled" for indicator? MFD core should skip these
properly and not fail probing the driver.

> The MT6370 binding passed dt_binding_check. The missing-indicator
> diagnostic was resolved on both boards. Three unrelated charger
> diagnostics on the Volla Phone remained unchanged. The MFD, RGB and
> flash driver objects built without warnings with W=3D1 in both built-in
> and modular configurations using Clang on arm64 and GCC on x86-64.
>=20
> Testing under User-Mode Linux with a simulated I2C adapter reproduced
> the probe failure before the fix. With the patches applied, the RGB
> driver bound successfully when the indicator was present. No indicator
> device was created when the node was absent or disabled. The flash
> driver bound in all three cases.
>
> Earlier testing on the Volla Phone confirmed that the rear flash
> remained available with the same driver change in a downstream kernel.
> Testing with indicator LEDs was limited to simulation.

So this wasn't tested on a real device with mainline kernel?

Best regards,
Roman

