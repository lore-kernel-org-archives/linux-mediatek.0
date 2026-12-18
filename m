Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E5C606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CIOZ+IRl;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=HLmVtJoM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eojaNJ0VwwhILEOxdtKbjTFMQbZqqsLr67X30nYgx64=; b=CIOZ+IRlzR/nwd
	gBCZMtUrtqSon9Ewn8VXFW5rYRfl46b5kjTLpXPF63H7YI6E/GtFDeitX6BEm4keeMB3rYCpCrSlk
	5rLlUGqd//ZBOsKvQ28v26+ksa36TB4kZHTJrl23vC7GNjk6cFVoTIQDf8OQ0i7kvNieMG1AyWXc1
	YEjwuaQtGXXgD99zl+UzDn5ZyhJljbF9eWm/xCK1jzIqNf0TLQ0R9RSEElQG6kcwUpEpH4js76eXb
	eMuP/vrNqPvXIuL2QuOBO1u55Ad6abiFAjp8ToxeV1L5hkibQkM7BC2msS8+spEXa2D3xPWlxfuBL
	MjZsMhidIUd4sLGJkyWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTJF-00000001bWg-0atE;
	Fri, 18 Dec 2026 08:27:25 +0000
Received: from mail-24417.protonmail.ch ([109.224.244.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTJC-00000001bVU-1qW9
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 08:27:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797582439; x=1797841639;
	bh=eojaNJ0VwwhILEOxdtKbjTFMQbZqqsLr67X30nYgx64=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=HLmVtJoMIMG2QClGJoc4XFhbVlMgAaJDcNSjyvpMaHxt/+c2Yufk4mOzzOxsJswOc
	 6aXDbyY06T2XA/xbFlyXzTqErNLANLbWHxGXJUEqI5fkGodF8f+S6+rNg3suZXdqS4
	 oCfgFuLdLD4U7sDF9izy4sEP1AVV+k/RWof7b1ph+AN90JHk5HgkaiR0eaqy4RWTIK
	 0oIk3ZdQLL3zpPrCEdeor8yRzF29xR1FyK6XaaGtjFgBsNiLi6nqwO3Tu6DnSH7Wql
	 qeiA7XHKnS2xWCZyAMd1UsS67oEsA7kvoSqKeUfJEXnmFbGirYdoJt7oYgNqAPyMSj
	 zNrYTxJPbP/Pg==
Date: Fri, 18 Dec 2026 08:27:14 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 3/6] watchdog: mediatek: add MT6835
Message-ID: <9k136jz5WZWgJQJjqRXSYli8fUJPBhBUa8hQoGJ9Fq7VDga5jZj_3xCpCB4Whh8wBKoImKJeGfdty7FhvTtR3n46sO-gFDFvcgDneIJinzw=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-3-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-3-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 284f0a952811cc2b6a281073f10767394b66f374
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_002722_632620_DF00C517 
X-CRM114-Status: GOOD (  16.26  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add the compatible entry for the MediaTek MT6835 TOPRGU watchdog.
>
> MT6835 watchdog registers match MT6589 but the TOPRGU reset layout is
> not known from the downstream GPL release, so no match data is provided
> and no reset controller is registered.

If you're referring to the downstream kernel here, please provide a Link:
reference, since the cover letter is not included in the git history.

> The driver is needed to stop the Motorola Moto Pad (2026) from
> resetting after boot as the bootloader on this device leaves the
> watchdog running with a 31 s timeout.

Nearly every mediatek mobile bootloader does this. I don't think
it's necessary to say this in the commit message.

> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  drivers/watchdog/mtk_wdt.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
> index 1630ab65d593..0703368bb1d1 100644
> --- a/drivers/watchdog/mtk_wdt.c
> +++ b/drivers/watchdog/mtk_wdt.c
> @@ -595,6 +595,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] =3D=
 {
>  =09{ .compatible =3D "mediatek,mt6589-wdt", .data =3D &mt6589_data },
>  =09{ .compatible =3D "mediatek,mt6735-wdt", .data =3D &mt6735_data },
>  =09{ .compatible =3D "mediatek,mt6795-wdt", .data =3D &mt6795_data },
> +=09{ .compatible =3D "mediatek,mt6835-wdt" },
>  =09{ .compatible =3D "mediatek,mt7986-wdt", .data =3D &mt7986_data },
>  =09{ .compatible =3D "mediatek,mt7988-wdt", .data =3D &mt7988_data },
>  =09{ .compatible =3D "mediatek,mt8167-wdt", .data =3D &mt8167_data },
>

The change looks fine to me though.

Best regards,
Roman

