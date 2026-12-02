Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A2E606A339
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 18:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YmGf0ZyQ;
	dkim=pass (2048-bit key) header.d=protonmail.ch header.i=@protonmail.ch header.a=rsa-sha256 header.s=protonmail3 header.b=KJam2sQz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t6Ly4Jw6jyBA/LT7nfRj171DYeSiBHdlaDs4RVGXYnE=; b=YmGf0ZyQwVDzJN
	oBC1+lYr9f2RQcsJ+wQNYmoGfmtWm2Oym2JWzGjCKTBIL72KL3cJHJaRtM082oLAIh3D5x3CqfTHa
	dYRQHEwwGdMvgB5csD0uzBb9w5IDYV7P+bdVr0CPbXd/1qZ2XO1onca8Zp6LMFxhwZe4ueDAkrNHo
	mmXBBjDjCepPpqxAbyyBkhYzC9W20Met+Kg5L6u/8HAeHnFCFWs6eJQthctVtVhKM4cpj2Zqrh78I
	ilKKizyPSu0mUilmNGAH6MnjqbIp+TQFHolSZtoVjNZeps4SFLqDd1WZG/VshagjSD0aJSty1pvsY
	BxHc1de3c4jd+0lqKPQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYp5o-0000000CXr3-0tOm;
	Wed, 02 Dec 2026 18:30:12 +0000
Received: from mail-106120.protonmail.ch ([79.135.106.120])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYp5m-0000000CXpz-1QR2
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 18:30:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.ch;
	s=protonmail3; t=1796236204; x=1796495404;
	bh=t6Ly4Jw6jyBA/LT7nfRj171DYeSiBHdlaDs4RVGXYnE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KJam2sQz58xEzjq/YTdyPoguCkFW+hA1cS7GQX05X8yuwzPTVahrZSc7MbCARW2L4
	 Uz34eSbXuu6LKBeSjmQphN3jXFr+9FRZHDirOVedopaRQ2uc0E4If0PmDo+eSMSZ+I
	 ZICw3e1SuhqG45hsZDUdL1+Yg8tt2+W1MCLfc/Q/5Pru1pcJ34HgIRd89RixHMvXN0
	 ZdEVO77KrLZ8o0M0i/YD9xvYS4mt91O1KfOPcMV8O/fGaw34NfoHfyRoOQv0L2NK4t
	 rJPWe5dNSdz3nQDz6RHH2m6QzZ5PkHZwZEDjDWxfkCWy+XI4tA3BFC/cOe5ioMavSP
	 v1NGHwUxjm6Cw==
Date: Wed, 02 Dec 2026 18:29:59 +0000
To: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
From: Ben Grisdale <bengris32@protonmail.ch>
Cc: rva333@protonmail.com, Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/3] memory: mtk-smi: mt6797 support
Message-ID: <20261202182953.6ba6f5dc@ben-desktop>
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
Feedback-ID: 27291966:user:proton
X-Pm-Message-ID: 1b05377435ca2de1f404a0dd1303ec170cd02e00
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_103010_525363_3C12CA52 
X-CRM114-Status: UNSURE (   6.35  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 20:11:45 +0200
"Roman Vivchar via B4 Relay" <devnull+rva333.protonmail.com@kernel.org> wro=
te:

> This series adds mt6797 SMI common and SMI LARB support. SMI common
> requires both dt-bindings and driver changes, while SMI LARB only needs
> a dt-bindings update as it falls back to mt8167.
>=20
> The support was tested on Xiaomi Redmi Note 4 (MTK) with out-of-tree
> DRM support.
>=20
> Based on Krzysztof's for-next tree.
>=20
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Whole series,

Reviewed-by: Ben Grisdale <bengris32@protonmail.ch>

Best regards,
Ben Grisdale


