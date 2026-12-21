Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3C1606A334
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r1Ql7A4D;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ShF1TKb8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=01NsStWX+AFI5oSDP6DTscfVbw3MEhLBQEANkhJlCNg=; b=r1Ql7A4D2mY2xt
	OqqOZ+TnC8/TiIO6i6F7bSnWL/yM14DJkUN3q9rI5ZeIouyQo0lE8g8F/ShV6pWG5oA3UJMNXrJMR
	WVdvg+ECze6lHnycCg1yJM04wZ0EQjXQrReu3hVNE0suxlmK29N6S6bu0i4nRQGG+NqCnM6AE2Y8B
	+LhVfQSn73w4SppQENydVDWFFMsoXAL6JbKckkWKtn8EB6UgRwVnFz/XIfT2zjs2R5eYD9OX8Oa1I
	VJhry04RQblsRtU+wF3VxVZb2VrtPXPl9+o2MMy+GZpr0I85hKvuYnEH0zcM7Z8saVjFHWPeNRonp
	vdVPdIv2DbiBYC2XGmTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcrE-000000081Ri-26Go;
	Mon, 21 Dec 2026 12:51:16 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcrC-000000081RA-1RWG;
	Mon, 21 Dec 2026 12:51:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797857471;
	bh=Y7/wrsiKjILshNPJ5vHx7nVsRlKZBgPNMzAj1BySV18=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ShF1TKb8kPMuZjFfk6qY+rx58ELuwbSvS/qtSFuE6jfA44LIf58GI3p6O9QIyO11V
	 VZ9cueKTQfvQDn5YfeHeZfjq4ZIOh4qJCRdGD4IrbTUTy+obz0kz3rYB8NmHF1hgOe
	 pz5zn0wzfe40EffQVQT6YUfh6XDvcoX0pgv8THrnEVFWWmhmCoWf0wUGjkNtou+Y2R
	 uAUMTrZRBVU97hN8OSxSf0uUemwbESpfIjySJ0JBxDngv51VTm/OGEiee5YyU36PVY
	 BXrCKUCTR8QLevuxSn9Fzt8xrVe3nnZ6fiG6XXWOfCpHzvWGvbNjucDRhozYxgmfGP
	 2c7tVcyA2jpwA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A4A5D17E04DD;
	Mon, 21 Dec 2026 13:51:11 +0100 (CET)
Message-ID: <b49a21d4-aca7-4558-b106-839a23fa9b2d@collabora.com>
Date: Mon, 21 Dec 2026 13:51:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: mediatek: check ioremap() return value before
 writel()
To: dave mad maxXx <davemadmaxxx@gmail.com>, matthias.bgg@gmail.com,
 linux@armlinux.org.uk
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261220153805.26011-1-davemadmaxxx@gmail.com>
 <bac3374e-e05f-4377-b957-ca425a739d82@collabora.com>
 <CADy8qZisoJK_MWHgp3H=8MbjPNYoYadr6KPT=VRZUjqwdVYu=g@mail.gmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <CADy8qZisoJK_MWHgp3H=8MbjPNYoYadr6KPT=VRZUjqwdVYu=g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_045114_586402_0A75540C 
X-CRM114-Status: GOOD (  16.75  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 12:55, dave mad maxXx wrote:
> Hi Angelo,
> 
> Fair point -- I actually received similar feedback on another early-boot
> ioremap() patch. At init_time, if mapping a single fixed page fails the
> system is already in bad shape anyway, and skipping GPT6 enablement would
> leave the arch timer clocks gated regardless.
> 
> Please drop this patch, and sorry for the noise.
> 

No worries, it happens.

P.S.: For the next time, you should use your real name also: fix your mail client.

Cheers,
Angelo

> Thanks,
> David
> 
> On Mon, Dec 21, 2026 08:15 AM, AngeloGioacchino Del Regno <
> angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 12/20/26 16:38, David Maximiliano Hermitte wrote:
>>> In mediatek_timer_init(), if ioremap() fails and returns NULL,
>>> writel(GPT_ENABLE, gpt_base) dereferences a NULL pointer.
>>>
>>> Warn and skip enabling GPT6 if ioremap() fails.
>>
>> How can that actually *really* happen?
>>
>> Cheers,
>> Angelo
>>
>>>
>>> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
>>> ---
>>>    arch/arm/mach-mediatek/mediatek.c | 3 +++
>>>    1 file changed, 3 insertions(+)
>>>
>>> diff --git a/arch/arm/mach-mediatek/mediatek.c
>> b/arch/arm/mach-mediatek/mediatek.c
>>> index fd3a8834f..b3d22eb3b 100644
>>> --- a/arch/arm/mach-mediatek/mediatek.c
>>> +++ b/arch/arm/mach-mediatek/mediatek.c
>>> @@ -26,12 +26,15 @@ static void __init mediatek_timer_init(void)
>>>            of_machine_is_compatible("mediatek,mt8127")) {
>>>                /* turn on GPT6 which ungates arch timer clocks */
>>>                gpt_base = ioremap(GPT6_CON_MT65xx, 0x04);
>>> +             if (WARN_ON(!gpt_base))
>>> +                     goto out;
>>>
>>>                /* enable clock and set to free-run */
>>>                writel(GPT_ENABLE, gpt_base);
>>>                iounmap(gpt_base);
>>>        }
>>>
>>> +out:
>>>        of_clk_init(NULL);
>>>        timer_probe();
>>>    };
>>
> 

