Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1DB606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 13:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QbnySYDT;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ZvnHFY9C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zdYe2qXhrZJPIS6XMHIk5IBoxdJf8aKBH8Un0GMQ8HY=; b=QbnySYDTd6aIrt
	J3P6MCTVbzOO980qhRcjRqyO2u2AsblPn0xaNWxAyqq5IkSZnyb1/Q8NvBevh/u9mlx5eqEyfpQUF
	/JAzMt2os7Bpw5MCiZV4NxBDRMNiaJUGuC5Kf6lTAZ7VawDflhZEDvlSkXqpQ08jEplJ9H3lNK6ZE
	Y41/sbTIRWiXqaVI1+lQ03wq3U8PPVKc+s7hdLDTQrbqR8OZZ54a/0NkJZjWQRW/f0+Wgi5R3Ozf+
	Urbxy5lM9tcZ4Asb8jNfGLJY9ArH2AlA5ziY6/5/6jEMJmtP+AjxmMqJ7+R59wLQ+9lNUjtHvMY4x
	AARy226lKr8/YuIXMp6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjnW-000000050Np-41ab;
	Sun, 13 Dec 2026 13:39:30 +0000
Received: from mail-24418.protonmail.ch ([109.224.244.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjnU-000000050Mw-0w54
	for linux-mediatek@lists.infradead.org;
	Sun, 13 Dec 2026 13:39:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797169165; x=1797428365;
	bh=zdYe2qXhrZJPIS6XMHIk5IBoxdJf8aKBH8Un0GMQ8HY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZvnHFY9CvZMtjibnkV0bYXI5BUtCwY48TIs0p2Ij1Ulo+KQ2qAP/uS/XQs25hbAC0
	 lURlaDbyIOD//9v+/DHag7OSBoNf5KY3vcz8ogo7xA0F7sHXl19G7LJLm/yI/Tv8fP
	 ScYhzWvidH7Q8zxbu5Xk9G5g8cuMzfsfWTtS8ZGA9ElAVaUmyG7bs/mRBMN5tKeEK3
	 omGnMoHCpAMlLmvpWSqdJDrBpnckAJjYL7AO3Ymi4272W2u9SaVE1+NQfDkEgsk9PT
	 O303aSTqYLOuLZyQpMV4HrfiAvHAFXy40gIFjzmx0z5HKBrEvCbEKOypP7lRXtJh1T
	 ouw2d1394SbDw==
Date: Sun, 13 Dec 2026 13:39:21 +0000
To: Dracen W <dracen1111@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Mattijs Korpershoek <mkorpershoek@baylibre.com>, linux-input@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
Message-ID: <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
In-Reply-To: <20261213133433.19460-1-dracen1111@gmail.com>
References: <20261213133433.19460-1-dracen1111@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a7518c7ceb1e5bef1a14f2c38952f80475b8495a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_053928_408663_52F557C5 
X-CRM114-Status: UNSURE (   8.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.6 (---)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sunday, December 13th, 2026 at 3:34 PM, Dracen W <dracen1111@gmail.com> =
wrote:

> On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x14=
c)
> differ from MT6397:
>   - RG_HOMEKEY_RST_EN is BIT(8)
>   - RG_PWRKEY_RST_EN  is BIT(9)
>   - RG_PWRKEY_RST_TD  is GENMASK(13, 12)
>=20
> mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6),
> GENMASK(9, 8)). As a result, programming the default timeout (0) into
> GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
> and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
> long-press reset even when mediatek,long-press-mode was enabled.
>=20
> Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.
>=20
> Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dracen W <dracen1111@gmail.com>

The same patch already exists [1] (correct me if I'm wrong). Please
make sure to check mailing list before sending patches.

[1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov@g=
mail.com/

Best regards,
Roman

