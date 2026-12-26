Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0EF606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 21:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=22NlE0fc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMtD2jG2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=; b=22NlE0fcQTxSsQiZC4u6xRu+Gm
	YsWn/trc1ig6uWFpsFahORupkjpu/g9f1k4PhrORtO3tL2WlQ1SwPtYm+cXSGKh/gB3l/PsFMwIVD
	0P98TSXUGAWyS1AlxeQASv0rNbM/savW+xTjZbOa4LL1f/05AZLvJPdfqqIOix6HFqCjaO2ZRiUTS
	EGPFHDHJVabZdlrYDivizM9mUhOZQGz1hbqDQVjQRfq6nYZeX+2Ee9TA2h/6oyWwc6K4KEW3Dnz7J
	16ZdORq8PvbDscHefQPCCacpsnfIilnr/jqTIaSeeS96ErCocoJ/4Pc+i2WF/BGnjLPU3+gzgK13r
	7tgWlc9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZOb-00000000Eg5-3Do5;
	Sat, 26 Dec 2026 21:33:45 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZOY-00000000EfN-181f
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 21:33:43 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1d6231bbce7so1383553c88.0
        for <linux-mediatek@lists.infradead.org>; Sat, 26 Dec 2026 13:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320821; x=1798925621; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=eMtD2jG2PX40af59MtNRo8lep5I2itn0LDrenYGqDCpSRYz16Lfu1yw89XkaNK+BKZ
         Jcc9vTVDlXwGmIoyT4HEw6pA5qZgObsClpIL/4NKPLb45jGu2HiH2ENPlhqUDL1dpvdh
         4yUvx/WXZkeBzcTIgvfNpnTIYPhIriSA7Q+j3IRFqnMr+NHHCNDPZ7pNqYM5t3NlRHga
         g9pWqe6ayD1r/+4iIw5ptMrIdo3Fr5v9CNtpOSbTqT5X34A/5luwTSwwHWU3l3ltv5w4
         cwruqPRBtPtIOQGwtkYYmRjNTY1D+0oGVXSQ3OlG4KI6+b4oZslUg9ngnclaOcRSsGpM
         anSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320821; x=1798925621;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=Sns9xI6/cU3pnGFJ+eYGBG1ZU3VhmJ8WLo5JdNgI3LDkqv2mV9GqcvD2PGBxbzrutu
         qwnsQI8kiJmtOZ/sw60UM8aHSVba+vvWudgi3EuvZUXwbfO9N6Rqn1Tdz1U153D54uLj
         B4fFyVPIr1IDJDvOMp1T+ukwvktE42yRt1JVSnnFhovFCb4C5Pdv13Qpltz7kr+vNHws
         mesO+X2xBvtbfrfiMIrTRmcjfvQk4Psja7rhj2aKtpkVVbyi1AuEoBhCBOg1mOUG0Zt/
         XgojQkunV+uljyy6P5Na0mmogSfBg1tGQnBcadHJJ3NO/CVMeZWvAsOKgtmfKzCt9Ljc
         UsTw==
X-Forwarded-Encrypted: i=1; AL+hErHm61O0I98/HsCn4xTZHZWNkv7H4ulCmbAw/66ardod1MJjBpogWDYSb7AYtcdbnSoOOXvrovuLEHhTO89N4A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHeBE12+QPoO9QsE7besE5ZlMao1+nK+sFcoiTFwXYlhydiMf5v
	w+lAAETsbOmSpnMR7XlGYjBmxKvb5QCZMuRBeKOjAK3vma0yHYdg2Lw8
X-Gm-Gg: AZFdTZemFgxHI25/9oUOstZ4Z5CvqCPrKBFglIKakWQjFWTYNUGEBHQFiZstGs1ebIB
	MeKBBn4IIKP2SXj+39lVCtApocZwivLgXE+3QR4Eh/3xjhFCdw2OAIphM6XS94RuwaVCl6QVtvL
	5YfmCFvda3fBgzRUGfMpovVv2Oer7FBJU2FfDucFaFj62rAf7hDcmOXAK9/RHZgUwHHUWyjzInn
	lf9DhATNg2pN9ZY9jl8uS9TFyRUumLM3Elb/DjQTszxTSIUVsGZvEnuv0FzFXBOEluWSz4CHBMB
	MVf7ZqSL6yqtPf7a/OEtKuxRy3/wZ3iZZ0M1q09sYFt+wlgv3WWIaemirMpUX9UZxNXUuYDWMtt
	to5f1r3D82hnWy1iUumc1ed4L4t8vN4eqAro9tohsnEsMApvkeI8j7PpRPcIolmfaALE9OqNiwZ
	tzM6Zm+AVDvBGAV+y3U4/lasXylkkCdgoqAt0FTjZQCjcSutFrgYXF95MrWhA6e6M8cr5gfzbji
	BZXQvJLdQ7fK3KYgddcYWfAROIAdpKEKylrDCFEzN260KlS7J9Zwn2wgKBfq4xNcbVxEXN3LZjM
	g3EPOm/elYAbECXSbA7bnUKp9W4Rz9RFM/vfGVLliVuEoyc1QK8KqPNV5P26OtCwfhZCV6/QwAr
	vfbHm7OCNLXzeiuc=
X-Received: by 2002:a05:7023:c9c6:10b0:1c3:bf29:9e2f with SMTP id a92af1059eb24-1c9b373834dmr16269546c88.3.1798320820868;
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm59249201c88.2.2026.12.26.13.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Date: Sat, 26 Dec 2026 13:33:39 -0800
Message-ID: <6fcdd8397a4c5eec22b7ff32a02c39c8@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: input: mediatek,pmic-keys: Add MT6363
In-Reply-To: <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_133342_328675_128FD4F8 
X-CRM114-Status: GOOD (  16.08  )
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

Hi Venkat,

On Sun, Dec 13, 2026 at 02:04:19PM +0530, Venkat Yadlapati wrote:
> Add the keys of the MT6363 SPMI PMIC. Their press and release interrupts
> come from the interrupt controller of the PMIC and, unlike on the MT6397
> family, are described in the keys node.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> index 140a862ecfbe..920f6510fb2a 100644
> --- a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> +++ b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> @@ -11,6 +11,21 @@ maintainers:
>  
>  allOf:
>    - $ref: input.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6363-keys
> +    then:
> +      description:
> +        The interrupts of the MT6363 keys come from the interrupt controller
> +        of the SPMI PMIC, and are given in the keys node.
> +      required:
> +        - interrupts
> +        - interrupt-names
> +    else:
> +      properties:
> +        interrupts: false
> +        interrupt-names: false

Why put interrupts on the parent keys node instead of reusing
"interrupts" and "interrupt-names" that patternProperties already
defines on each child key node? Right now MT6363 allows interrupts in
both places even though the driver only checks the parent. Looking them
up on the child node first with of_irq_get_byname() and falling back to
platform_get_irq_byname() would match the existing schema and avoid the
unpaired 3-interrupt gap below.

> @@ -31,12 +46,25 @@ properties:
>            - mediatek,mt6357-keys
>            - mediatek,mt6358-keys
>            - mediatek,mt6359-keys
> +          - mediatek,mt6363-keys
>            - mediatek,mt6397-keys
>        - items:
>            - enum:
>                - mediatek,mt6365-keys
>            - const: mediatek,mt6359-keys
>  
> +  interrupts:
> +    minItems: 2
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: powerkey
> +      - const: powerkey_r
> +      - const: homekey
> +      - const: homekey_r

If DT maintainers prefer keeping these on the parent node for MT6363,
then child-node interrupts should be forbidden for MT6363 and this needs
to reject a 3-interrupt configuration.

We will also need to coordinate with Angelo's SPMI MFD series once v13
is posted so the keys child node is described in mediatek,mt6363.yaml.

Thanks.

-- 
Dmitry

