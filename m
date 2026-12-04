Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC891606A322
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 11:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YU+iV1TL;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=buqKstDT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kccSIvpXr0vUnH7bE3d5SdZBjAdn6hSuRh4hGP+rN1Y=; b=YU+iV1TLanlYPy
	L78YbkHy7SkLoOXAGCGAB8wFpW7VT6P1JEqfniPgQajuuBnKefIVp41r3Y/dnadsQF0d7NDCYli44
	Y7eLw3WsAgHPSuP4MxMslNzSXaIl6tLFgonX5gePSVO9plAITbAD3H8aO97KLFKGrRq6JbYl0fKY8
	rdK87JSD6ofbenc9+y2T9dIyrZbY3Jj2D5HCOFeTngFu7MLT+w/8mt4/apVJQ2SstCu/n0KCS6GP1
	8bmJfJrk9UTDCk/dyjsLeIZ+My4Y1iPWhMZKhWM+WQYkPG0RemM7xf1rBCRjvCxRfmn0pe7PvJEQM
	8/6cjNI9e+FASv15M3nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRlO-00000000Aeu-26AW;
	Fri, 04 Dec 2026 11:47:42 +0000
Received: from mail-10628.protonmail.ch ([79.135.106.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRkj-00000000ATK-39fF
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 11:47:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796384798; x=1796643998;
	bh=kccSIvpXr0vUnH7bE3d5SdZBjAdn6hSuRh4hGP+rN1Y=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=buqKstDTV/kmjNok26XK3uPxn+a7QSK1ic/WkUARjDBfAoYjEFQdzJFCnJC3TEXxR
	 jSQU9q47wUJrBYAJSFj02iRUkbnznT78tEuw6B4FlWJ6fQBzizrwHhVpFBkqt0QU+m
	 3aKmVsfDhi11ITIp7kYHe2sgB5irlUAXXgsUbhc1hrE6oqvGgihXj52zM9mtOfIu+W
	 6nNf3gIn4JTZtU8Xj5f5cbPjSE3wjY4x1CjrH0fdjHfXiLQKpwya8i3ew+NlYHVoY6
	 yOyNExylxbKGuM2VsZFwo1+oMDJMcpq+lyxuwy8RyJblbnXjR3f8Cx48CvUqSt2n0M
	 fCspfQq8Y7PZw==
Date: Fri, 04 Dec 2026 11:46:32 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] thermal/drivers/mediatek: Add efuse calibration support for mobile SoCs
Message-ID: <i8wTZCUZPnZlzWAZh8xYdHpyqKGuvFQm63mgwsFGmLgAOFkOHSzmtnWu9VEPwbUGX-SSW-B4nxgbRQGsw6EahnEr-hrnR7KgAh_42sP0TKE=@protonmail.com>
In-Reply-To: <20261203-mt6797-thermal-support-v1-1-19595fe11814@protonmail.ch>
References: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch> <20261203-mt6797-thermal-support-v1-1-19595fe11814@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 2fd7e800c2e16275b97b3256e454c8bfd8d94083
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_034709_139419_CB36C73C 
X-CRM114-Status: UNSURE (   7.71  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 3rd, 2026 at 2:03 PM, Ben Grisdale via B4 Relay <devn=
ull+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> The efuse calibration layout on mobile MediaTek SoCs (MT67xx / MT68xx)
> seems to sit in between the V1 and V2 layout. Whilst it overall is
> mostly V1, it has additional entries for ADC_OE, which is otherwise
> only seen in the V2 efuse layout [1] [2] [3] [4].
>=20
> The downstream driver's implementation for raw_to_mcelsius uses a modifie=
d
> version of the V2 calculations, with differences being: VTS value for eac=
h
> sensor and slightly adjusted constants / slope correction.
>=20
> Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/medi=
atek/thermal/mt6797/src/mtk_tc.c#L326-L659 [1]
> Link: https://github.com/NotKit/kernel-4.4-alps/blob/master/drivers/misc/=
mediatek/thermal/mt6757/src/mtk_tc.c#L257-L570 [2]
> Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/line=
age-24.0/drivers/misc/mediatek/thermal/mt6768/src/mtk_tc.c#L280-L643 [3]
> Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/line=
age-24.0/drivers/misc/mediatek/thermal/mt6873/src/mtk_tc.c#L212-L584 [4]
> [rva333: select calibration value from the struct field instead]
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6595, mt6768, mt6797

Best regards,
Roman

