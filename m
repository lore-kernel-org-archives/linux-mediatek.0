Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34801606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 00:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wp3zpzgF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYXfTV45
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=; b=Wp3zpzgFTC/W7U
	6cJAXShIm9m1VKLWdgdMu6pNAzwjSaBRkJhzSySzNAyeQwuT4yuVB4AxZdIruX4HWkiOmNXgYZSoS
	+fIdOVxUNedoTD8bDOiaFadJSsKgtzzHbJv4ppPTwDyVk9MUXgI3zdYe04JZk/Sw1A112FVsVqsDL
	jshTPMX2RQ0cKNsCAMGDYKeD9ve5EM/YACZzZ8zT7Rh7Nfs8KypyBKVOUkgyMTLu1hqqM/cb/Le+7
	Lg5hG/ONmjmLX/5MM/Ycg0jZqMr3qh2KXSmCArHqkykPBI0fxauykXfam4iwsi9gsvDVNUi3xcses
	lplTVjW+T2q/YKE35TqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xei3G-00000003o0p-2aEk;
	Sat, 19 Dec 2026 00:11:54 +0000
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xei3D-00000003o09-2dqE
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 00:11:53 +0000
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-5603d476bc8so28006221cf.1
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 16:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797639110; x=1798243910; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
        b=iYXfTV45nvi51faj3Ev/cPqiJfqYHc7GIqaxoFWcy4bz7Rj1sI51ucCG9mvlhA0cx5
         KJg/yh9KTmuK1/lj3u1sPwDNvd7MZgc/ccTAdFxHbh4aelI0VItGsMMt8YekCrQEAfCj
         Bi6mFW74tl2pF18ndOZ2xcNBiiJCjJahMjuuCMUy7DoFcdSXyJOwCitHoQ72t+noD4xv
         4Je60thiW5xFk7XK6gXCZqlTsqvgQPFxAYkULPpSec3JFQ0nOZy+/Gsm3XCmNQMBXPjR
         GVQrP8DsFLtLU9KHJjPabKIvi2bn8kkXzFrYXrS3kCgUxCT/TOTuiflhoV2/Lf2qRSz9
         BznQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639110; x=1798243910;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsif6vuRDuKPcatbn/NJ73XoEwznnhCJxbegcVl1V8w=;
        b=fVkFtNVDFt2I6zBwZmadW9ZtW//ZNNkXTsm56kbmJYQnulOJjC6iYMcJ58cRr2I7pQ
         oXI6HSWumTLlN3u8kAJMzJp6O46nQYz4kBo6c++EHtqRB3lD1Sqs8PHXo94nC/D7HDHX
         K5BS0IQtuLlHx1Vye5CvA6UB0nH6/zj2ZILX2DBeVk80BM9jvPmn7q/lficfZ2owud4A
         uZSew6CHJzN2/1RQGGPZFIajvNdIC6/QSdTJRjDw0bjsPWu84DOyh0JIXgX/GzpKvVQ5
         mzJN75vsnR00uZT8pg8heTVIrhF9Js7o2WjZm3hS+7rJU8BVLpG+xXpA4HkjA4dkW1Lj
         GPXQ==
X-Forwarded-Encrypted: i=1; AL+hErHl2e+Daeq+Aj8zo/3wIUZDAb4M8CdEw51WJvD6AFMqtGry6JzwjOvYpMbAI+jDRJB7roMoXhKgU2urj1DLow==@lists.infradead.org
X-Gm-Message-State: AB4q+uHrU/wsK0BrY7HQ7/10WfQpHNMPXSngxSpYWr8qyBVa+B3e1fE8
	UVJ9uOCpDLbWc5j5OsWC6wx+N6Xekf0pRAO4IWR756YXDrk+a0vgwAru
X-Gm-Gg: AZFdTZfHZEJ26LIq9woqYjmdt1b3gBvgzVXudzimmGpWnyf2FHPMh/FfAxMBX1qrhVy
	w4r/FtHn3mKb0v+LIKPv1LAXX+sazYP6pDJVd5P2FXU66DuBr4VmimChYbgXpFeN/73C6gYIiAz
	Kd3XJ/eBfd8H4eU77X3+nlKFvmr8gTQBnE99VBdRVJAp0E29kSa/8cfcvXDMI5Ocipb05WlUt/g
	JMb2gi2C9timSKeDDpW+brzayIzZPc1ZO9KcDoakdns+NJJMLqqC/oYRcHzYwFijTzjh8D5RQCN
	8LbpQEaBEoewipZ96O6ZggmPwfr/uj2FrpIrT24L9Vx1r43cSxxA/JEstG071mwLw8mSXxDL8T6
	le2N1p8l4XESovrOQvfK9kuPyAF6BYY5cf1BADTfxCbH0G2oS4lkuzRpdJq3kRuzyl+xoQ9NTrN
	FW+uJ0F/71rtES2kyg+PfH3uK56GtEVTMswwNeqRdBjmvAqbcMOSf7zi7MY/SZepJU8HqJEUcne
	LxzuxaRdhiLIbGRF5zh/+TFURBwS7IF+KfYZi1nt83x5xfuWEasQ6amu8iOf11LRiuih4Yuw27Z
	LINLADsDmIcDcsj1N5gKAykfOcVu/S2o1dCbkLbCOqT9e+bNP7zXg9XNW0eoKC5OKBc3+AjE1wM
	8udRUEziI3iJK8GlTtpwlcdSw7FJLEoIara1Vo9Xbkf7R9uhapj8YwNVS28crTzyWFYCUUFrav7
	gkLxKOi9YXTiffjaNNzL5+Uo7Gkj4OXMw9Js6FF3Z7
X-Received: by 2002:a05:622a:1390:b0:560:3c3e:3453 with SMTP id d75a77b69052e-5606a63cb90mr4014641cf.72.1797639109689;
        Fri, 18 Dec 2026 16:11:49 -0800 (PST)
Received: from [10.110.1.132] (pool-108-26-173-186.bstnma.fios.verizon.net. [108.26.173.186])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm1444861cf.19.2026.12.18.16.11.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 16:11:48 -0800 (PST)
Message-ID: <a9a96817-cd7e-4e33-aa98-c434373901b0@gmail.com>
Date: Fri, 18 Dec 2026 19:11:47 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: add MT6835 and Motorola Moto
 Pad 2026 (sycamore)
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-watchdog@vger.kernel.org
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161151_689351_A52AAF53 
X-CRM114-Status: GOOD (  21.05  )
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

Hi,

On 12/18/26 2:52 AM, Roman Vivchar wrote:
> Hi,
> 
> On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org> wrote:
> 
...
> ...
> 
>> Bootloader notes:
>> Lenovo's build of MediaTek LK refuses to boot unless the DTB provides
>> certain nodes it expects (SCP, VCP, empty emicen/emimpu/emiisu nodes,
>> and /product_region). Because those do not describe mainline kernel
>> hardware, they are kept out of this series and merged at test time with
>> fdtoverlay [4], alongside a minimal placeholder dtbo overlay for LK's
>> dtbo partition (details in [5]).
> 
> If you want to stop LK from polluting dtb (with, say, their downstream
> properties or android cmdline parameters) you can replace it or shim
> with uniLoader or U-Boot. It should provide better experience than dtbo.

Thanks for the tip!

> 
>> Testing:
>> This tablet has no accessible UART and the minimal series has no USB or
>> display, so the series was tested headless with a small initramfs that
>> checks at 50 s uptime that:
>> - all 8 CPUs are online;
>> - systimer is the broadcast timer;
>> - both clusters enter the PSCI idle states;
>> - cpufreq exposes both cluster policies;
>> - mtk-wdt is bound;
>> - both PMUs are registered;
>> - sysfs cache topology matches the DT.
>> Then it reboots the (originally Android) tablet into fastboot at 70 s
>> on pass, or later on failure. It was observed that the tablet rebooted
>> into fastboot at 70 s confirming all checks passed (and mtk-wdt was
>> correct or the watchdog set up by LK would have restarted the device at
>> ~31 s).
> 
> That's an interesting way to test things. I wonder if simplefb works
> for this (unless you have a command mode panel).
[...]

Thanks for the suggestion. The panel is in video mode so simplefb does
work, but needs a non-upstreamable patch. LK reserves the framebuffer
as an ordinary reserved-memory region that arm64 refuses to ioremap(),
and LK halts if the DTB adds a nomap reserved-memory node overlapping
its own. So there's a hack early-boot patch to read the range LK passes
in /chosen (atag,videolfb-*) and mark it no-map before the linear map 
is built. All of this is of course not needed when there's a display
driver but that will come as a later series.

The interesting "headless" way to test probably is a remnant from my
frustration where LK kept halting until a specific set of things were
in the DTB and so on, so I asked a LLM work it overnight autonomously
by booting blind and catching the device at preloader to read the LK 
logs, and flash a new boot image to keep trying.

In hindsight, many of these quirks probably were already known, just
not to me :-)

Best regards,
Haipeng


