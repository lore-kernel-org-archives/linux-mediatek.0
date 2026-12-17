Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC20606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 06:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RHCn8++Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeZVqKSC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=; b=RHCn8++YF5YH/r
	qjnrZY/N1mkTwCYRi+fnxl6sk6p7hTiu+5dkETTFlO56LUtuPHIEJBOetESle9OKFozqskBVRniT4
	yhhNIaggDR+TZMHHSHie0x3LsQxJbHXhEYywFhJTW75JHfJzLHiPxA55nvhbeO006sPAbHNxOIu10
	/CxepIm/cdEWWtKYaCxGfLJVNPPDEdFhGc2ZBtPCCGu8IzlaADrnoJ0igD3gtAcZWK0U01Z3xj5+a
	Qnzszd7OsRSKbnCkpD+mjs1lwfL+VCU98WSPqg2xyzwGxFS8bGkvZ7FOEhvSBuh3aPaQIgif/6WL3
	dbUjpNSDW43RI6gxkaWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Sz-0000000Ftns-2VdM;
	Thu, 17 Dec 2026 06:59:53 +0000
Received: from mail-qk1-x72f.google.com ([2607:f8b0:4864:20::72f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Sv-0000000Ftm1-1Tur
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 06:59:51 +0000
Received: by mail-qk1-x72f.google.com with SMTP id af79cd13be357-93f20c3aaa5so39993285a.2
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 22:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490788; x=1798095588; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=SeZVqKSCD5gBy8hO/6S98cJgWnPNBa2n6p9hx3KcexHiLm80l+FxWBHwLRnVbeBiDh
         MAvtgVBGDLsspnBFBV1apg6N4B/dR647QXlNsfXLGefZbewH0HIuaNL7Oxe6lFAotdKY
         No+DfGnFJbhPP3aAK9Dwc+wyDboFjqDoedwz0z9xziEmvp07vOcrZtl60xQpgEV0qvUn
         TZSBHvaOQaZhAOwb9GSJd4Uo1EF5T47Bd9xCy6Ar2720vlRQDw+vFj8noo6iY71SDQ3L
         PDWZndZ7yMkd+5W4QVfjoonW7yoIpAnBZFHv7eYzY8feuPEU2XtPSqQzTLUI77cMKh7S
         TvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490788; x=1798095588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=P3gczP+sGDBfUh3oQf8RQ2Un+c9or5oLPlkuAsVBis58rR5Pt/wWrIGzwpf7saBJyL
         guZQ4A4jTWAVZlHSa2zz3P5IQenXOF+vJH9nRwTL3xJixwClRFfinmmhpCBSCyCWMoh+
         4GUWC56hv64uNr3ZfSf44Ky/AjrPLHfoCZILm/WsoC/4z/iCif2JYjxQSVi8VVtvNMLw
         cVBhxNIkcGs4WC9mB3P4ZbXPUfIdhA47FRUM2mOlKzETubflLo4vtz5OdRoWuVcxHiA6
         x8FG76IbEFqpRAP4aA+XohXewqBRtkpNfeW/meTNpLT0dl7KE759crsfx9dD9f/W5jx4
         rAFA==
X-Forwarded-Encrypted: i=1; AL+hErE/yyUem1U9+hmvN7c92yfqpNfnl0pRe8IXrfeQMHIfGaj2J38aPsZBZsH2iIPhsIPMvR0hoqOsGd961Oa2NQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEkLgTY8AoSTYsVVE2OUuw645p1KYL4gxxOgzjCVu0OhSsBx0o/
	SJDob7noQHaD0sBdKiRz1VK/JibfZNVCRyx81aAyqIGqmm0qqyQ31Nkv
X-Gm-Gg: AZFdTZe5+muCmIJdWgHOfRO60XqQ4MbjermN43yhkQ1Q6JyFDUXkzjqaSS/LfeIVG9J
	axpF0zmbjgW70r7rG1nhNymSOknCwOT7hFnUh1fPXt+FNxMke8lpGhyHER7p8WXQUWnmhVTKd6t
	YY4CUJLOb7Ze3x2RrsWYDavrJWkIErWL9nz8VKqIYgqAae4Yo8MeRpgoLzRjohQdkUH1NFV6BL+
	dJo07PUFIKIoRtS77yxXoCnAAV001lTxL5EhhcV1orbf7bhiGObWdNAyz7Fx5EPD0VHaJbMlIMR
	6tlHvQVcqe1s+Iwmipe2Q3w3wp0KnR7v18v/+WBttsKrfR7voA1K6pKLVeKKTbNSP3L7iYbnlE8
	EPFq76IMpzKVgisrSEAP1emwR4QG6Dfsuna/6xB5E5LGXhClxzTnq+MfHPV8KR0IdzzHqRs+jZ1
	w2ZazW7Ly7idM4Qb7uYFXAo9mp6pCPSVFqrx/rpJtCdQ01hhLIJvQMQYeW1DrxShvgIxGSj0+AO
	09y7ugem6Jz5ifJI5IAExSjcy2T+XaE6L+ZQAgsnWVDFj1Q7l58Ujw8yHnzF9szW6CyfC3GYOg4
	6Tpw/HpdhyC1h9Xb725qLzHWP6CkWwBUu1geC95xMOzGqKVwe5wW2u6fKf7RFpBDRvUqAOGIMAS
	rtyOMgnJrHN43gHz2D5TS5h67MP4GUN7+M26YOqbVYwOE9l8PUxinGTldvoxMjNO7mDRdxQByXg
	==
X-Received: by 2002:a05:620a:40c5:b0:94d:7587:2d63 with SMTP id af79cd13be357-94f120f337dmr144168685a.37.1797490787720;
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm308135185a.39.2026.12.16.22.59.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Message-ID: <c1f5b0af-5bb6-4727-a868-8d01fbd03201@gmail.com>
Date: Thu, 17 Dec 2026 01:59:46 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: add MediaTek MT6835 pin
 controller
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
 <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_225949_397472_E6BCA93A 
X-CRM114-Status: UNSURE (   6.76  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 12:20 AM, Haipeng Lin via B4 Relay wrote:
> From: Haipeng Lin <jimmie.lin@gmail.com>

[...]
> +  '#gpio-cells':
> +    description:
> +      Number of cells in GPIO specifier. Since the generic GPIO binding is used,
> +      the amount of cells must be specified as 2. See the below mentioned gpio
> +      binding representation for description of particular cells.
> +    const: 2

[...]

Sashiko alerted me to this stale reference. My apologies I missed it
during cleanup, will remove this description: entirely in v2 as it
is redundant.

Haipeng

