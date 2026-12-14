Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC151606A32F
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X9hhD33O;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=dCj3ovKx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IxOVKIGn/o/WSo5+olfVUS1oHEm3JWd1Gs8UoHr0ngs=; b=X9hhD33OAitQYy
	nw8nGRXL99aCznfKQTRX9fAZFiwoMcpSd3UICZMOrn2ZfhOmWiF1gBFlaU88HBaGtQkXx00HIcLcL
	CDHFcZ0Zqxg/KSA4YQ5Zl1tLzJvKxszb1VC71MZUSJpyUcHFscBAxsTyyh+ZFoztu33TIoZCn1fb4
	2R3lr8n7a1mLmeinmyJUuJNy36w6dVn8H0ySKDUqavNGbn/GJqqi5atcIs/yL91vgxG/CjWzh8JTQ
	MyeY6zliH1U4C2KtUBMEBOYKHID2XwVOQZxVzjvJi6JXztqtlHibaQjMyXmrrRnHOttj0nIuzdb5B
	q6blMIFoRSgrfI4VCf7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cj-00000007LY7-2bKQ;
	Mon, 14 Dec 2026 11:26:53 +0000
Received: from mail-24417.protonmail.ch ([109.224.244.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Ch-00000007LX8-1qWr
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 11:26:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797247608; x=1797506808;
	bh=IxOVKIGn/o/WSo5+olfVUS1oHEm3JWd1Gs8UoHr0ngs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dCj3ovKxjGHLJrtT387nENA5Nj3hwR7mANiyw7rZWjiKXqpJBGmM/JlmKwlK2iVW2
	 UapF8VCzXu3ccjhvZiszedc2jB8i7hHLj2zRRGDNlm+k0pfdqtSIRlaNJAAu5seMSa
	 tdMRXLEKU10Wj+qhb2+kf7AX+Qe8JxSG7LQqhrb0SpRCSGUHWg+EwgjT6Lm4OYVEpI
	 gEFtMRHwzFBSRYK1emjvk3RZqocqPL6wp3ay5nhMtkPhq9xYVGpOcM1eThLnY8pBB7
	 KScJTET61+gxoCavLSFo00Onu2aOGFJpq1BATp4k1uq/yjJTZkF1/FlxD2iVGMqEDo
	 5qMCJfc5Zrh4g==
Date: Mon, 14 Dec 2026 11:26:43 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org
Subject: Re: [PATCH 5/5] arm64: dts: mediatek: mt6797: Switch to the new power domain binding
Message-ID: <xSF10JLXrXxVNk-xtdmeRgfdSOBJRAYFH2Dbld9OTeUpzCyoImTNX-SIZ_nrBFxBwWShPJOTuP_LXORrN2W9OF7im2ds471idO5EjIKfBy4=@protonmail.com>
In-Reply-To: <20261213-mt6797-power-domains-v1-5-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch> <20261213-mt6797-power-domains-v1-5-2bb5854f6ed2@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: c81042f25cc911ef8b25b801b0275f889396d94d
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032651_636643_A488EE98 
X-CRM114-Status: UNSURE (   7.32  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, December 13th, 2026 at 5:26 PM, Ben Grisdale via B4 Relay <devnu=
ll+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> Describe SCPSYS as a syscon with the SPM power controller as a child
> node, so that the power domains are handled by the new mtk-pm-domains
> driver. MM is the parent of the VDEC, VENC, ISP and MJC domains, as in
> the legacy driver, and MFG_ASYNC is the parent of MFG, which is in turn
> the parent of the four MFG cores.
>=20
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)

Best regards,
Roman

