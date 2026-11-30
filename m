Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE282606A32E
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 21:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SSjao7Xa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfQOxwfc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZmCb7Upyr7UH7m+3CbWv5DXp8JhEgiHxwgAmtcP/AQI=; b=SSjao7XaYkmNmo
	vPgLnqquDDfmZ910gprN2nd1+kfDfUhH8a3cS5YJU1hKuF9jlrbfcgbJUj617k6BrhR0LdZwgwYOw
	GEfgBSfg78K/oJtpOBZscn4i2c3YnNjgIf1gBD5/YFM4oqHFLblNjwwq7XoVTvWar13JcBwvyRZi1
	gWYjy8EMAZa+Wf1sYFMN++RKSAfGGfOvitTgK6Xa133Iahr5waN+SEIZ4sXAgvoDiDFukrz2zJNUW
	ouz+zClHW8Tj0keGTVg+7yJbMAAG/JodyKHDt6iYxYKwvuMauaIh7eQuRVUDrbV4afvjJMVM9LbiM
	QHHseIcCTU+J0VNZE3FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8pq-00000005rQW-2ADo;
	Mon, 30 Nov 2026 21:22:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8pp-00000005rPy-0Qxz
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 21:22:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83FEF4120B
	for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 21:22:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679581F00898
	for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 21:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073772;
	bh=ZmCb7Upyr7UH7m+3CbWv5DXp8JhEgiHxwgAmtcP/AQI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MfQOxwfcZo3Wm5bVB/lYVOyF09dN9LQWw5kLh+vmmH1yms0SlTJBXlU/6/zKaeQ6b
	 nqtdaU01q8J0HLT7rPt0jUW/q7H97bHlbpD12OnZy4CX2B82toIpSezG58yzCsneEk
	 Qizo2ZD9EfTQo09zlw509gB3jckfZ65rMGvotb6Gj7msVGcrvuA/sK6n0JzsUZ/ECe
	 z5+uAaiNuuWix3WJmSGAsg0r0b07DZX0/vRIZXu7K7H3Fxr2PeVa1C5H2T/LKKR40O
	 jcl9mZqGguF1kFc1t8LDlcHhHEwnT+63tSRolkFZtJlEsoO/6SMr3YmGtzVcbSSSFw
	 wMLDERZIlOJog==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso7746396e87.0
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 13:22:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTM6Yfj5mhfK9IvVc61m69QZmQGv1BHecaWrvU7pep263e4riyoqo+XmLmCTtZZWokkNsmxc7tdJ1J1UsEmg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/8Pxje7HXpjxEQGWEO7j9sXMop74LsKQagf0+qKPD6U4kSMPSP
	ZCcCcsjGI9/b2Vc7jZIv4a8xvJbmzHhXoS8FgwoEGYOMHzFykdVyK3SAuJilTLPrf8HpBwBvMJW
	9m7G62TQPYhyycmHMddGbLEVS9hDHNl0=
X-Received: by 2002:a05:6512:2312:b0:5c1:4fda:a97a with SMTP id
 2adb3069b0e04-5c1bc7cf9d7mr9614344e87.24.1796073771217; Mon, 30 Nov 2026
 13:22:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124094059.3882014-1-john@phrozen.org>
In-Reply-To: <20261124094059.3882014-1-john@phrozen.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:22:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLksbB4Qh1ONcAEMfZHYSqfiWcMgwxgDU2smLQ07Ga5Aow@mail.gmail.com>
X-Gm-Features: Aa3M54rkeTUIpZHrEGEGnq_bZnmUZn6QxHVUVvcNKU3ezWqLNMlxg7C7stGRPe0
Message-ID: <CAD++jLksbB4Qh1ONcAEMfZHYSqfiWcMgwxgDU2smLQ07Ga5Aow@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] pinctrl: airoha: add AN7589 support
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Ahmed Naseef <naseefkm@gmail.com>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	devicetree@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, Rajeev.kumar@airoha.com, 
	upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi John,

On Tue, Nov 24, 2026 at 10:41=E2=80=AFAM John Crispin <john@phrozen.org> wr=
ote:

> The Airoha AN7589 has a GPIO controller like the EN7581 one, with a
> third bank for 74 GPIOs in total. Its pin functions are selected
> differently: a separate IOMUX block holds a 4 bit mode field per pin,
> eight pins per register, and mode 0 makes any pin a GPIO.
>
> The first four patches prepare the shared driver and change nothing
> for the SoCs it serves today:
>
>  1. The GPIO register layout moves into the match data, so a SoC can
>     describe more than 64 pins.
>  2. A function group can carry one IOMUX mode per pin. A SoC
>     describes its IOMUX in the match data: the width of the mode
>     field and, from patch 4, the mode that makes a pin a GPIO.
>  3. The chip SCU becomes optional, as the AN7589 needs none.
>  4. A pin requested by gpiolib is put into GPIO mode through the
>     IOMUX, so no per pin gpio function is needed.
>
> Patch 5 adds the IOMUX to the syscon compatibles. Patch 6 adds the
> binding for the pin controller. Patch 7 adds the binding for the GPIO
> system controller it sits under, which also holds the PWM controller.
> Patch 8 moves the GPIO register offsets to the common header, so the
> AN7589 data can describe its own register table, with no functional
> change. Patch 9 adds the AN7589 pin data.
>
> The series applies to next-20261123 and has no dependencies.

Lee applied patch 5 so I just applied the rest to the pinctrl tree
now.

Thanks!
Linus Walleij

