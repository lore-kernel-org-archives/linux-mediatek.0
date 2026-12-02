Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AB5606A334
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 19:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MK2Z8sHu;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PQiDb4Ee
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UDG7rQA1YW+C5ueP0zc1Km7HWHA24N4OSlURFJU8JyY=; b=MK2Z8sHuEyIYnt
	NbCIGOuX/br9vVhlaTkH/H9Ne8UYtZx9DC4GMYzoCYOH90zyXK08Xix+g0PzvP1oMNFloIg2PwkC7
	8ZE98W2jvBZs6OVIic1pQ1Yir+Nzgmr8GO4pQaGMISEUUBCZ+5AkI0RQ85v21WytUTL88dyfDbA47
	n2wwXtMgDxdq5Zdp22iof7tE6ipisV+g0vg44hcrGthHlA0L1DTYiiZ37tVtZp+NthcErm++3TyD3
	6AzPsEa8+HC4HyEm/UFmO7iX+1++bheyYzU9DaY1mtxghWBsMFRywLcGZ2nBjIZNgHw2Qcx/a6vRc
	/bhxUSHrMgmOhhh6ws5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpyq-0000000Cd9A-02ap;
	Wed, 02 Dec 2026 19:27:04 +0000
Received: from mail-10628.protonmail.ch ([79.135.106.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpyn-0000000Cd7p-00QL
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 19:27:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796239617; x=1796498817;
	bh=UDG7rQA1YW+C5ueP0zc1Km7HWHA24N4OSlURFJU8JyY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=PQiDb4EeeagiSo0olQMExw+ZE+Vd3+6lx0MFR7tRbaAFRwjQ3h3tuL89TBqllOPrW
	 xKo3OVGcfFIqhtrU/V1DqzKVv2OXPSI/OFtwBKBCfxWi0t4f1TwLbN9fc3eVsSfgw6
	 y+xqvlEobTs25DGoDz1++pjMl/bpQON1HfD6hyWOXeuosFjHNdLPFXVRMNnn9wYluj
	 K8sa34v1+icd953cjmgqdwtqTwnEPlnd+Gqd/msYGb6T880VbPaMyqnDmmGteUMeAk
	 Ym5tHcqOWspS4wjtR9wknL4qwmNb4ykTvyHIGukpnm4JGlTDCHRoZFrJOy1FzKQOnc
	 w1F1RkD9iXHpQ==
Date: Wed, 02 Dec 2026 19:26:51 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Sean Wang <sean.wang@kernel.org>, Yassine Oudjana <y.oudjana@protonmail.com>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Andy Teng <andy.teng@mediatek.com>, linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 4/4] pinctrl: mediatek: mt6797: Add EINT support
Message-ID: <_vFb3r5kDATAykHHhW5Wad0nnzJc1mpx6XP-qFW3i924QTbZLO7I1dc6ssUnA0cCJLgwLDTTboyLm0Sdxm2Ib4UlQCGDraKgZDtqERSFpP4=@protonmail.com>
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-4-86e87235fcb8@protonmail.ch>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch> <20261202-mt6797-pinctrl-improvements-v1-4-86e87235fcb8@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 02ef3cf7af74b9b3fc50f8beee0d611b18e39e9b
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_112701_241544_48608154 
X-CRM114-Status: GOOD (  11.76  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, December 2nd, 2026 at 6:47 PM, Ben Grisdale via B4 Relay <dev=
null+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> The MT6797 EINT controller supports 192 external interrupts. 174 of
> these are routed to GPIOs, though EINT70-EINT72 are unusable as noted
> in the EINT table of the MT6797 functional specification [1].
>=20
> Among the GPIO EINTs, only EINT0-EINT15 provide debounce registers [2],
> sharing the same debounce time configuration as MT6765. The functional
> specification also marks EINT16 as debounced, but there is no debounce
> register for it.
>=20
> The EINT signals for the EINT0-EINT16 pins are only routed to the
> controller when they are set to their dedicated EINT function (mode 1).
> The other GPIO EINTs are routed to the controller by default in GPIO
> mode (mode 0).
>=20
> In addition to the EINTs wired to GPIOs, 12 EINTs are wired internally
> to the PMIC, the C2K modem and SSUSB. Define virtual GPIOs for these
> after the last real GPIO (GPIO262-GPIO273), as they have no physical
> pin. The remaining EINTs marked as "RESERVED" [1] are not included.
>=20
> Add the EINT number of each pin and describe the EINT hardware. Also
> use the Paris PM ops, which handle EINT wakeup sources during suspend.
>=20
> Link: https://www.96boards.org/documentation/consumer/mediatekx20/additio=
nal-docs/docs/MT6797_Functional_Specification_V1_0.pdf [1]
> Link: https://www.96boards.org/documentation/consumer/mediatekx20/additio=
nal-docs/docs/MT6797_Register_Table_Part_1.pdf [2]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)

