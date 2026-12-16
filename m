Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3CD606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 04:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qwMNIIi7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUULsCfJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=; b=qwMNIIi7sGYlS/
	kHWMixNU5Rlshi5jSAhrfBBjGx1ucuj4COuO0cf2YhGdEVBZzG/59saDyBjTwRSafddkWep4Msety
	zTw5yjMhjwf6PKmzbe8nWOXrKXmBEhIyYIQzTaE7UtAaLEE7wll/LFmFzHAJDPcwdDuKJk7ro5641
	QIh7zrGyzOX7HAHaEdEZJT4V0sD+LtZ3eegAmm7Rpi0gir6msmmUKhUf9K2+JMuUVVDcFfsJbRA3N
	/Iw1NvM8SY00uFHWpctA1ou0ybBeljShVUoyDzSLOFG5khJO8hm8gmg3qoIgh2SWIsJCsT8+YA/B5
	3o1AbwrHALV7uoiQIxmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgFM-0000000CLf1-1Fla;
	Wed, 16 Dec 2026 04:04:08 +0000
Received: from mail-oa2-x0b.google.com ([2607:f8b0:4864:30::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgFJ-0000000CLeC-2SPE
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 04:04:07 +0000
Received: by mail-oa2-x0b.google.com with SMTP id 586e51a60fabf-462dec1c4c5so679901fac.0
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 20:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393844; x=1797998644; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=WUULsCfJJV1cdTqmLT8s1zl/zjklM0Dk2vbfJneyMAzh/Boli9p3s3/VXfpGnhipvk
         /LWVYfgPgCH7jlYDBcephuqUpfFeLpe/EHWnDT3nV5gGLcbErTaEZoShasBT26bef4hZ
         859Mn4Q0+0EHJyXm7XScTyCIpvxeq4BKdKYL96N/Uiv+7DcfF6sLYh7YHYXYzxIcCIM8
         JWEM7uflLuwTslr/sUVngMudRLbSkkmXQIHqxhSKV5RbGufn7BpoW0s4SEuopIyp0XQs
         bzAqFAqQ2Gkmwwa8MPlQLNzvhLCMYHcYD+ZzMreUF4dBxXFIHrfCK2x7OAFX3pznfu/s
         l50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393844; x=1797998644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=UGvkrpPOieYPNtFNkEFdwi26UAfTJByoEb7xfD1G/dTNxwNLpaQPUgSNU2cKzW//gC
         sckPpoAyVlMyVz285licq+k6e5nszTlYe6ZHDPvUvJG6ZMRo9lKI0zpY8DtOsC0B8liA
         RScTww0lQ4vRnZHtRCMEVMx0Ibufha4EfFSZtx0HXwQAiWubgrtBOe5+Ycnyd67vVg+Q
         0nmYU61Go0OLHpliqgn+Gm+fF8jPEbIoiRlBOxrPNcsLoOLF5AnId5SEHj5UnLe1hrrV
         A14o/SePj52/ooEYIazD8+C63p1M5TMahZNvBR+0jvzFPqeO6ILw7BprKRigZZU173UU
         7tvg==
X-Forwarded-Encrypted: i=1; AL+hErGMqQXSrBkBWeVJ4lMpMBXhD/HeLylclZ3YH24EhyX83L7QVdokRcoNci3LShvlNb9ufowPBLnoZ6ZeM96d5g==@lists.infradead.org
X-Gm-Message-State: AB4q+uH9p+CS5XiIgBczTZ1D1u1Mh/6Ujbq6H27obVffNsKHT6DSE8W5
	7sZB7DtdusX7sEU/blHcja0Ak3I2ukfpZofA7i+Avx5d40NPvqqQe+j2
X-Gm-Gg: AZFdTZfy8yqwvpd2b1D3w5Dan8ZTL6sjE7cqFRHIn6mpaIbqzObVDRbHSTsNru2yorq
	vSHWoyHV4dbl08BZj2pRwLGypAXwqMb/9DKkIjlHZvBfPkR2F1mQSHWrWgu4JxkaiScg16rC7LJ
	6ILZcmVcpje/B3tO77vvfEwmwrXTFSFMAJcrZwzJvwp5tIZ9E/OguT+UvTLVdm67EPNa4P1tp3+
	Rh6kEdrPcRkimj3c9w4jWiHgf4aAaNQdeHbTSnOpCkhrbLs1ookoq29a9cyGXqDQerWWHoePJbd
	/L3xpNLUCgnIVpeksVaAQDX/Zs97qruPIlauqitDtNC+ZriGllhEnmTUBYzfMazMX+MYk7A3s8s
	Wa2HxkJSFpDT6hn1jy0uZp/qHVfSlAb6ypONFTR4PzlTPJwUg2oa9c83NmJtaPuWMsGPzn5QGSM
	scV39xRxOhb4c7VaFJifqNsinW8b66B5gbVzG4I061Q6uVGIwECMyiqvMa9EwJjFF+Hr680GwaI
	fx85K33d4xf8YCZTnWBwuliZNjlKUtJtZ6VOIcss4OQww2Ngq869kKUMLTFJSP/zytPKjAaUZbU
	Hub3RZqt7CnClMs+KI4k+7uFUXMUIQFoFsWe9O7wQturuvFPtSX8XlTs4os1fAXgzdY=
X-Received: by 2002:a4a:d84e:0:b0:6e5:5dc5:14e8 with SMTP id 006d021491bc7-71ff80b15bdmr647174eaf.86.1797393844434;
        Tue, 15 Dec 2026 20:04:04 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::d500? ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3571453fac.13.2026.12.15.20.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 20:04:03 -0800 (PST)
Message-ID: <42f6417c-112a-441c-bf78-bbdd91393b90@gmail.com>
Date: Tue, 15 Dec 2026 22:04:00 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Akari Tsuyukusa <akkun11.open@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: bmasney+clk@redhat.com, conor+dt@kernel.org, devicetree@vger.kernel.org,
 jbrunet+clk@baylibre.com, krzk+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 matthias.bgg@gmail.com, miles.chen@mediatek.com, robh@kernel.org,
 sboyd@kernel.org, wenst@chromium.org
References: <20261129014745.3375923-15-akkun11.open@gmail.com>
 <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
 <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_200405_851097_C7BB0754 
X-CRM114-Status: GOOD (  10.01  )
X-Spam-Score: 1.4 (+)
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
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 12:10 PM, Akari Tsuyukusa wrote:
> Thank you very much!
> I've added your Tested-by tag to my tree for v2.
>
> Best regards,
> Akari

Thank you Akari. If you're not planning on changing this patch in your 
v2, I'd like to ask Angelo if they could take this [1] with the rest of 
the 7.5 clk changes, or as an early fix for -rc1.

The infracfg conversion it fixes is in clk-next through 
mtk-clk-for-v7.5-v2, but without this patch, every MT8173 board writes 
one entry past the clock array at boot (KASAN crashes it), and loses 
cpufreq entirely, on the A53s as well as the A72s, as in my test earlier 
in the thread [2].

(Link below for easier discovery, since I'm replying to a reply of a 
reply :p)

[1] 
https://lore.kernel.org/all/20261129014745.3375923-15-akkun11.open@gmail.com/
[2] 
https://lore.kernel.org/all/f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com/

Best regards,
Ryan Brue

