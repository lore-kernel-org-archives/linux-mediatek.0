Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C91606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 07:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vmsXoeoS;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=M4Xxk3AT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LD6aYDinEf6MqN59LkUELe7i7Ld9TR4DS5VMGPhHdak=; b=vmsXoeoSxnwz4B
	QckJLXAOYOFOSb3k9Dw4Emsdu8jW5LJahoiUjrSl7QCWrTE1NmKLvh/y6aVkkBuI+Zy9dZhABcjQG
	Hx9YkRC+aiG3fDxdFEAQVgNK38Unz3mbxFepzq6VrJiJka+3GmgcsuVgwT+47vVvDkFWr7tVcjJEm
	uUfID5jQn0YmCt3YP2xjkUGN+ogoVu5Uv3HqCRJbjVyL+5SO8BPm07IPa3Ux+oStWlQwMLw/JkWOq
	FNe+N+KiF6s2g8mi2olVi+2P1vFtsahudybaoW2ybwpzXU54ZwF0al2eikqeadW0QuYL+NmhG7CTV
	pLG/qRN/rVYX7J8uT2GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSrJ-00000001WAw-3lHU;
	Fri, 18 Dec 2026 07:58:33 +0000
Received: from mail-244121.protonmail.ch ([109.224.244.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSqn-00000001VvC-0ZoR
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 07:58:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797580678; x=1797839878;
	bh=LD6aYDinEf6MqN59LkUELe7i7Ld9TR4DS5VMGPhHdak=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=M4Xxk3ATudDzegRK05k6SZgGJHugFrG5+uFLSSYDucWy5lgSsoMljAyMA/EQ1eszl
	 U+/ylSQxZ9NgUAoN0yS1i3r/d3JzNxXSGQ2EAWdmNEJdROE/3qKfPFDe1h0LNOEJvl
	 Uh2GACJEhZ9abrAf6TpNBSC/XebEViFRAbsyKqdh879EztlnbWZ0a9E6T+6HyYsLQ7
	 vCzBvUhmE4G28ox+khshrXpQTvG8u/+9pNp93HnXUZ7dFqN3GsxqNjNgHmKda45po4
	 5K526+67J9GZLyC21Ft/P/iAbWpCE++KKaXwNTxAwnp+z14tXgbfrwe4IeSWmPF9ZA
	 cuN7yQOKrbtLA==
Date: Fri, 18 Dec 2026 07:57:55 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: watchdog: mediatek,mtk-wdt: add MT6835
Message-ID: <dhHmoLFjapmhQ9HW9YvTPWCKTGpjKVBtBVTDV21s-fy2tAmNwUG9c3rDXclkPHh2hXDNsHS88hCIpZ55FWvcekaz1SBKc4lk4mXY6ru1gZw=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 98321d140986cc1af2c86b703ca2a666d4e7dfb0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_235801_769963_A0B1C9CE 
X-CRM114-Status: UNSURE (   5.80  )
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

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add a standalone compatible string for the MediaTek MT6835 (Dimensity
> 6300) TOPRGU watchdog.
>
> MediaTek's downstream kernel does not define a TOPRGU reset table for
> MT6835, so we do not fall back to mediatek,mt6589-wdt because that
> compatible implies MT6589's TOPRGU reset lines.
>
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

