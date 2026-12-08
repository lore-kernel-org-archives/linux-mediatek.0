Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7527B606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 19:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4A2YTP10;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHgZpdAV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=; b=4A2YTP10B5l+ARpOIJUuZLOOus
	SmQ0yuANNjTLhzse//yyDYN8ReU9+8wGcfpOkBNYYcN/7kGXWs//7R+LlH6Pg1pLbk1lSih/MJyq9
	OTJiBKhcHOwda2egmicrRTrNVNrwdGt/WKFMTNe3z7lskZURVeJe2LGvmExtERPw2vcD3lmZbmIcY
	HTTRP6vVB32pRenYvHVeiGfXNY7qb5rs/5hs2O6HOG+UQE52ItJvXIu0CHAIX/Tt8wIXoEfHbRhrW
	P1XvFdEmcMVSo2ya/HGo4cZNM1ajqhgZ0RCEQieR/fQTUCqjlRZQHQ85wrVbOl7pvhNwN3iOGQoFE
	LuKS0Jdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb19T-0000000ABi3-3gAg;
	Tue, 08 Dec 2026 19:47:04 +0000
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb19P-0000000ABgg-2VTp
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 19:47:01 +0000
Received: by mail-yw1-x112f.google.com with SMTP id 00721157ae682-8b4e18369c8so1789677b3.2
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 11:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759218; cv=none;
        d=google.com; s=arc-20260327;
        b=R8sU5ssUIhwd0Hs7krx0LFp9Lb269Ku/6KWa0W3D1F/GJtF0+BO5dPQFnRy2DWfbre
         /89JreYNd76jMEul1VP1MYQMb8Gzng+1hdcWwcPRNBGW/w9hi2eE3/sp7KSe1+Hk0oqX
         w0IP+6/1JgNvVq6CFwjREhkiiElXiyC0pD69VaZcki0vChthYpK2nQf/TMvd5TCOcuRL
         kbyudCGpgozwl4we4xjARKwQ4kBZ9BKvmI4JKftSPLSPWdovxU/s64IOZfNlwnju636E
         Yoyb5gvYfTpDkC9ZO64su4KzV2X/ubNCO59XsSZo+ihoc6YKMjJW6A2eOYJJzlYgSpvz
         pz0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        fh=o8FvuguflNd6AROoF4+9NwdNjZ9XT2XAydZd7j+KyBo=;
        b=UXwYSIvue5LcM9UluiEIfCUPPGiA45ug6lZTUCEDGkNDqaXUiZL2jvSU89WfUy6OQ+
         0omut2Zj6tbb3nsYzrtk0mMAVU9I0wTfEUc9OPiFrUGotwZWHZNk0ZYb/FcgWM0N7PGD
         M4tMH5Q9zT3eiAjZaAOhVoVKeFiEnZQq3i8uQ2bmrdVV/zxlYOd2xIsJMUIi9SU+CII3
         XoMWMpUThQcjoapylOSh/aSXGqtr72QPTvqzbYZyTLzLszLpKg4nyRacVz7Wt8OBTts8
         meZDcVJcaVUeLwuttwweCX+ZrVGhTEjUug3tb8RPgNgY4ZjyEGWswiXevetO5+uV3Y7S
         Lhsw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759218; x=1797364018; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=yHgZpdAVWEKMu+mNJ64hnyeSNt05eZc2//2Dy48euKtJjJiEjKtNl2SO4tNWjlRhKR
         spQ2TXJncKhTjZZ07NL3Z/geY/cCyMNSlMW411+7xOFjbtPktIb5OKo00951V3kfuULt
         gPj+TMLqBK1H+uPv0lkMeR9jnviutNUry7pqlow8AT+ZPP4lPhrW6hYNOx8Gk6JA5mWf
         G8MgLh0ts3U2OCFNpZH/ctNdbheN5amu4UCYO0jCjPx6hAeZPg7P/xjDk42tjoskW6P8
         2RfXVsRCWMusJQg0JGo+K2YGCjjaLUW61fHgIn81fGttCxPCPwIZn1NE8hvuy5JweaSd
         ZhvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759218; x=1797364018;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=UXpjT69nh9sGEnydf26q8Gi1Iw+ONC7kPkJU2bsadtbFra+i+fBC2cjE0SyMtrihWz
         HgY6EVk5721MnDIVdt/pTODgPR5NMcqkk/HQEclAL2a2PI2+LX3Z7pb+vbQGRIKRWELT
         fFLakDxkKxE0N2N8T6ksMOeeQoHRSC6WiOdJug151f9Dr98hkRCNQKtWxPPHBnfEy1vd
         FQzS3MeoLciPNpv8l790tnKONbmv1Rk6S7Sgfl9etQN4e0tHDz8D4GgvcLPB8c4OJsZB
         DJ4BhgKyqvFYifo3IbqI859dU/VKJoNfJJRGDg9hUxZLBwBasBEyMo9cKtpFq84CbkLM
         Qd7Q==
X-Forwarded-Encrypted: i=1; AL+hErHRD4J99C2Tih7RIc0AnyAfdLBbEUNZf2q+q7wDOwh2RgTa4SCTrLLL6XQ2+5DfzIQ2kkXKpktvyv4emwa0Xg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHol0NGK1ANjVQNmYwb86uLVNgMJha3ONF+mTEeJPGCTygSSSk5
	tZKVeB7WlrKhx4iIJLwkQ55j3ZuTt1TwraD4P+vuiYtbejYqN3qaKK5I2Bb7YB7Mif2E/qk/jAE
	IXWTcxru4d8vJpyynwfqrXSHN8bpzZak5YCBe
X-Gm-Gg: AZFdTZcYZBBVUrusI8z9TPD07FSFG9CpYrix/KGpPMx/xq940+BX+xJBkkMy2AiDRVv
	cz0d+3OejgP0liTyr/5+eEuR71Z2+fdhOAjcbkcooIOncjEKu5iJP/czRCOThXMA2Rxvl8LUafP
	lxt0lwzSd7YsJcSReLTjmm+7DNoANIOhgUa2wLjAJpdPHMdVvmPEqhaXGmHso3tsRHdQImNVsGb
	5qT5uWnzJO7Q1NfC7I34LWZs5GkQ5NlNieNiP1Ynt3+B+99vxzZ+/h/XNyZR0YUmPiotTJSIIx1
	11/z4Y3yPDCe3VSnDWZ/K6Zi6A9midQl9iqe/QYls9MUyQRXgxUkTIC4MeJsu+0r5q4AYvKkxGd
	NjBCvvQt+erbPsxNrgUaIIE/BV/OT+hJ1en9cW4NPH8EAycr1xp674af57q81Sxy0gpPQ9RJsJH
	m/y8xzbOZFrjvc/cjlf6nzi0DNwaJYWmDr4ztCsyStE8l7in61Y8NjZZ3lV7uqMSeIW82qQQkle
	K8SYrtPPuIvx0obRXRAlNbFH/pzsFtbqj0eNubg0w==
X-Received: by 2002:a05:690e:43c3:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-6802db2bdc3mr25212d50.61.1796759217631; Tue, 08 Dec 2026
 11:46:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:46:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261208-ankle-evacuate-9c03c9379d2b@spud>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com> <20261208-ankle-evacuate-9c03c9379d2b@spud>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 8 Dec 2026 11:46:57 -0800
X-Gm-Features: Aa3M54rXTZ4x39eZdnc3I-n9RgwerwdRf9O3mGSb1mriM7CFplr8M8jvKeL5yXM
Message-ID: <CAKb52UTgQhgqJ1zNHT4=oib-rX_rxsT2-pBNfRS4WJ-WLxx5Uw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/3] dt-bindings: net: mediatek,net: add the
 MT7620 frame engine
To: Conor Dooley <conor@kernel.org>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_114659_657019_443C85AC 
X-CRM114-Status: GOOD (  17.90  )
X-Spam-Score: -2.1 (--)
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

Hi Conor,

Thanks for the review. I'll use maxItems: 1 for the MT7620 reset-names
constraint in v2. The common list already requires "fe" in that position.

Gleb


On Tue, 08 Dec 2026 19:00:13 +0000, Conor Dooley <conor@kernel.org> wrote:
> On Tue, Dec 08, 2026 at 03:46:07PM +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > The MT7620A/N frame engine has a single internal MAC in front of the
> > integrated switch, one FE clock, one FE reset and one interrupt. It has
> > no ethsys syscon, and its MDIO bus belongs to the switch.
> >
> > Add the compatible and describe these resources. The single clock and
> > the single reset are allowed for MT7620 only. The constraints for the
> > other compatibles are unchanged, and they still require
> > mediatek,ethsys.
> >
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  .../devicetree/bindings/net/mediatek,net.yaml      | 49 ++++++++++++++++++++--
> >  1 file changed, 46 insertions(+), 3 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > index 6bbd83c6aaf7..ef8e98f3e914 100644
> > --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > @@ -19,6 +19,7 @@ properties:
> >      enum:
> >        - mediatek,mt2701-eth
> >        - mediatek,mt7623-eth
> > +      - mediatek,mt7620-eth
> >        - mediatek,mt7621-eth
> >        - mediatek,mt7622-eth
> >        - mediatek,mt7629-eth
> > @@ -31,11 +32,11 @@ properties:
> >      maxItems: 1
> >
> >    clocks:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    clock-names:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    interrupts:
> > @@ -58,9 +59,11 @@ properties:
> >      maxItems: 1
> >
> >    resets:
> > +    minItems: 1
> >      maxItems: 3
> >
> >    reset-names:
> > +    minItems: 1
> >      items:
> >        - const: fe
> >        - const: gmac
> > @@ -137,6 +140,47 @@ properties:
> >
> >  allOf:
> >    - $ref: ethernet-controller.yaml#
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          const: mediatek,mt7620-eth
> > +    then:
> > +      properties:
> > +        clocks:
> > +          maxItems: 1
> > +        clock-names:
> > +          items:
> > +            - const: fe
> > +        resets:
> > +          maxItems: 1
>
>
> > +        reset-names:
> > +          items:
> > +            - const: fe
>
> Instead just set maxItems: 1 here, since the first entry is "fe".
> Looks okay otherwise.
>
> pw-bot: changes-requested
>
> Thanks,
> Conor.
>
> > +        interrupts:
> > +          maxItems: 1
> > +        mediatek,ethsys: false
> > +        mediatek,wed: false
> > +        mediatek,wed-pcie: false
> > +        mdio-bus: false
> > +        sram: false
> > +        mac@1: false
> > +        mac@2: false
> > +      required:
> > +        - resets
> > +        - reset-names
> > +        - mac@0
> > +    else:
> > +      properties:
> > +        clocks:
> > +          minItems: 2
> > +        clock-names:
> > +          minItems: 2
> > +        resets:
> > +          minItems: 3
> > +        reset-names:
> > +          minItems: 3
> > +      required:
> > +        - mediatek,ethsys
> >    - if:
> >        properties:
> >          compatible:
> > @@ -473,7 +517,6 @@ required:
> >    - interrupts
> >    - clocks
> >    - clock-names
> > -  - mediatek,ethsys
> >
> >  unevaluatedProperties: false
> >
> >
> > --
> > 2.53.0
> >
> >

