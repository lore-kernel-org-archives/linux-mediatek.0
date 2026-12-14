Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D3D606A32E
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 03:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2f4htplm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckpvxbvw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=; b=2f4htplmlJPFLR
	AJBY7ypamk30j45aD7Jm5KcrejoU4n76rYhQAXiB/X03TFBZLQqfNBJfctUUYXgPEUc+uo2IOSMyv
	VgDTGB6YbnZxERXYTn7pX4OZ2G+SB5nLj8jS9mihINdAhE77Tz5bC29AWjphRQg+f/s8M8GH1RyOf
	guphShMcDNoHtuxzammkGKFyM0fmKx7cL0q/XvpRIy517jz0ole3M5ZxSDF00yHMxuyBgyksTjPGv
	jBfowkq+lrnW7LfFDg1cK4H68W2Nt3z5Mb+Bv/BAreGLsyrLJOnFEJypjPgnnoUEzvBbg7CaboiEd
	RqxsP9sTJwbBUqeNet+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwiM-000000067Qo-28N5;
	Mon, 14 Dec 2026 03:27:02 +0000
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwiK-000000067Q4-30II
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 03:27:01 +0000
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-921df8ee95bso31312716d6.3
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 19:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218819; x=1797823619; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
        b=ckpvxbvwHonboUfv4yF/csZ7LpfTUrMQzzHS2XIs/u8a0xZHlnw+mIoaMc7f3LrM6D
         9HmBsXou4ugHOSQmOBP7YSEpfwcimkw8ckBTj5kdXp1ExzrVtd1PfVulqCYA96Uj/Lq7
         x4DgpYaroD0GIx6bzX1iLpxpDvEbMIvREGzVOBRW1zHL1lsWAWAwgy8aEOGmAsWFUDg7
         wZIV66XRdd+1ugLhca5WNgYBVsA9ppESf5lVT3RD/Pt3wEvrVA2QGfw//V5+T9S4Nuj4
         ZwohboHw6rWBENrCDS/mpvZFq++y+q4G4TP/BEMqlSb8UCk8WlKSP2WmWge62gSoj97J
         MA2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218819; x=1797823619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
        b=JHK9FvqLA15aoJpedU+V6hfewAT4WXNzP7RFDtCGmvzpAGejPfljQ0E0DI1JFr3ySP
         F7NEIp+WBSJq0H6JnD5erDP99TSg+50232xGWyE+fZTsVwDaJJa50/jHX3uD5VsY/MCF
         Artdym+bQh96B7Z2EyVVfiGTB/eju0g7UpP5gg/MUjRAWHp8IMBO05SDyMkT/v2b8JGe
         bb3pD1g3p55dmm1FuoGbJh55bTiAehIDLS4RAPAFfaYJvI02hkmOYpC+m+BBRIm7/emS
         QtXVFktY5TYxE043Rm9JBE13Btv4UpuanKgiHV6fPQyS69S1d/iFAPeXNFjpn4kcPm8f
         8sgA==
X-Forwarded-Encrypted: i=1; AL+hErHaoqeAq+bCgMBy5OMljKNM6HKZnUhVomYNKFXBUIJJElQYaZzvq3a6H9OZa1RRQQaRc6GxSrUg1QD9N+uIsA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHG6u4n1tZ7xxR6YAcli4/MKpiBPkMGTR6/cz8da1HuWNsh8s4M
	UyzaPB6LpaSpsyb08qseli0jnOF84QBfctuJANBNOLenMtlAlG8obejS
X-Gm-Gg: AZFdTZfJoE0dzDwbYolri7XH5rF6eJ5NKFCF3ayOE9OxTBFsWZfke9b8XaDSM5vYsyI
	biT95U3LVRDFU/1q+ak9BnLAKTn9DkOyIAmtDdyA9OjE8khR7QeyaVjN3Ako/8PjLJT/7m25ceD
	qw9XOIihAG25ezylvm/7gjJj80XqJFpc1cceglB8Bg2y+R0KHwxgJntA7b9sfOGiVd6p7BdtAWD
	MgVsPDnsQuoG2t6RN0RMBMiZfzEaurkczgxGs7xjmvgpeT+Io5c7Fa7ixFaCaexzi1YTz+/Cmdt
	EkmnltVhvMT6g10kRi8GYOHY50uYctF1IZO+t2wB5HtRAg0BXn0hSZs0MX6CuTAD1wCNC2Xk7ym
	md6saHvm8Mw/aPViF8nGNVYVAJBc+hY+KmWWEyzEfD8CA8vxr7cKEysDTdr4uPX/PDJMZCHSR05
	mzeY4ZC8GOzMDtkqSnTi8AYbLfduvz0VX2e9KEe4EpSwnDnCf+PQ1donze+pqQSWuvM2WRdJBF4
	tx7qsSqHZIWcQeH9BymsFBUjB/kiRXiToX600RaH9gAfQ1s8zKbdmpCgj51E1GHFXKRL3YnfPsM
	F7hvatAP/JpFSTzWeSa/7bsc2s22nZ9SmWa9Hl/pta3GgAEhkYf13ofZyf3/dRfvohAJRDDsMJW
	+zS+NO0VnDIjeFSrccGNeabN/3LqmlwySxkQT6tvs0ClDMC91X4AEqeSJk7iKSOTNBzwFjJFGDg
	==
X-Received: by 2002:ad4:5f8c:0:b0:921:bc70:229b with SMTP id 6a1803df08f44-923fc19eb87mr109979436d6.14.1797218818908;
        Sun, 13 Dec 2026 19:26:58 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm26270716d6.41.2026.12.13.19.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 19:26:58 -0800 (PST)
Message-ID: <59899d31-c6bc-4243-a40d-3702081bf75c@gmail.com>
Date: Sun, 13 Dec 2026 22:26:57 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] spmi: mtk-pmif: Acknowledge RCS interrupts in the
 thread handler
To: venkat.yadlapati@yahoo.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 =?UTF-8?B?TsOtY29sYXMgRi4gUi4gQS4gUHJhZG8=?= <nfraprado@collabora.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 phone-devel@vger.kernel.org
References: <20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_192700_767395_E23E9FA7 
X-CRM114-Status: GOOD (  19.23  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for sharing the patch, I used a similar variant for porting
Moto Pad (2026) to mainline and yours work on my device as well.

On 12/12/26 11:53 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The RCS interrupt handler never acknowledges the bank of a slave whose
> interrupt it handles in the SPMI_SLV_x_EINT registers: the .irq_eoi()
> callback that does it is not called by handle_level_irq(), used for the
> child interrupts when the RCS interrupt was added, nor by
> handle_nested_irq(), used since it became a threaded nested one. The
> bank stays set after the device driver has handled and cleared its own
> interrupt, and as the RCS interrupt is level triggered, it fires again
> immediately and forever. On the OnePlus Pad (MT6983), the interrupt of
> the MT6363 PMIC fired 100000 times in the first four seconds of boot,
> until the spurious interrupt detector disabled it, taking the power key
> down with it.

[...]

> diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
> index 36329eec2bdd..1ef94ad1f58c 100644
> --- a/drivers/spmi/spmi-mtk-pmif.c
> +++ b/drivers/spmi/spmi-mtk-pmif.c
> @@ -528,6 +528,14 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
>  				continue;
>  			}
>  
> +			/*
> +			 * Acknowledge the bank before the nested handler: an RCS
> +			 * request the slave sends while it is handled is then
> +			 * latched again, instead of being cleared with this one.
> +			 * The interrupt is oneshot, so it stays masked until the
> +			 * thread returns.
> +			 */
> +			mtk_spmi_writel(arb, pbus, bank_mask, i);
[...]

The comment is a bit long, I wonder if this would read better:
/* Ack before handling to avoid losing subsequent interrupts */

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Moto Pad 2026 MT6835 + MT6377

