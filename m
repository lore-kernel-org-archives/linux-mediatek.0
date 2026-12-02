Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AD7606A322
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 20:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lBttH559;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=QEu73D5D;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cj0kKP/9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=twiZMJy6eyc8bJup8VIrnvbr1QDhfayk7Rlmz7gw0U4=; b=lBttH559VS9FTc
	1JLbuqBuq0U/I7tOi+E2yKOm3YXky5nk14IPzgevJfAK6Y/nQ1R0MQRs0ufy0gTsOYiuffVY397iI
	TLgwG4QuhAvZVKSZE1kzncbjU3aaDkWwWZuLEA+i+deBiPWNkieMT69Z5e02YjKlBFX9c1t8ijU2v
	TnPuIkPN6AuGjjUpBdd5MYPsjmOo9MwcFF/THERxlRTQK4gz/a2tNdM2Q/+9wVwdzAfTwEsJ8omcG
	s2k0I8KwuDVGjk7TnT5uokuW3iuqYY8QEq1r7Y0b+gAgCcUlSR0pUnc3AlM1pLkEONxz39pTADAdS
	RyyWBWvN7dCNGsWZLsAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrEH-0000000CmBN-0mAZ;
	Wed, 02 Dec 2026 20:47:05 +0000
Received: from fout-a6-smtp.messagingengine.com ([103.168.172.149])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrED-0000000CmAp-2ZHy
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 20:47:03 +0000
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.phl.internal (Postfix) with ESMTP id 72E72EC0173
	for <linux-mediatek@lists.infradead.org>; Wed,  2 Dec 2026 15:46:58 -0500 (EST)
Received: from phl-imap-03 ([10.202.2.93])
  by phl-compute-08.internal (MEProxy); Wed, 02 Dec 2026 15:46:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796244418;
	 x=1796330818; bh=twiZMJy6eyc8bJup8VIrnvbr1QDhfayk7Rlmz7gw0U4=; b=
	QEu73D5D1XO6oHy9VytQBrZLV4RAoi6EB9KfQgttICf/v6dmiy4nie0DW+Oa1c7u
	OIvjvvTkg2OZZ0Q1hORFVcqFacenQATyDlFA+I4b0eOEYdFj/S0/6DRX7R34UFOH
	PxiR4hCPxebPMFhPoA0O0Dc16AJktdk+TfwvdfGkhEfNTEyV4w7FoWIpaT621Z4U
	6BKezfFPzle1MFGAVyt57JokP+uPO5uhne+Y5UXa31EaZ7P+HvEDR+L3yqvefsnl
	HSpkqhlLhNBUE9xb4bxAImOTOarn7kikzNY9hr4cnfg9yP7Y9plZbb8Br8a4Sb/p
	VPPeQKljfisH7HohV3wAaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796244418; x=
	1796330818; bh=twiZMJy6eyc8bJup8VIrnvbr1QDhfayk7Rlmz7gw0U4=; b=c
	j0kKP/947Gb2wDRCpFpxoh0Fq75RJ33lliQQbqhzCAxNC3+6i4qOxRAEF5TYishH
	oJ2g5ZnTsYLvjcvo00KMmRMXqqfSvvKKGQMYQW2pSgOMcY/iBOd8w4dyyyIR9gx2
	os1uHJqkpuNi4kDKiv0R1y/YO6OPCurSssW6svI3d6u8ZRMO7HqPeIGGAfAPN0sZ
	Q0CBc8b9Wmui5KAdvLV6pnrLIcaODjEtfJefy3SvVpUPEjRB/zMesJBpkz/Np4lW
	7XWMZEPKuER1qImanqVB6QfKvEXkvkhlnVNe+Jl7zcnyC2x4upWnoihKbrFaP3ZV
	MNaUxKR6go/x8IN5VXy+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796244418; d=fastmail.com;
	mf=PGNyaXN0aWFucGFjaGVjb0BmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LW1lZGlhdGVrQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:gI3CHevyCtdoeV7yKepD8P3qTOMN6S0kxicnH288jGl6ruD
	Ymjiq4wvNjNfPPKn6zUr8URpnsD9yEBR05SvqHR1pkQcOVd+xaBKyvcvCgbZbc+m
	ue++hP92f4Wv7ukS2cbjyPAXYsuAVC3j/HP9H0P46KpfaBuxaYuN/cH3I86Ff/W/
	+n1UwIuyL0Zu6QvnWS2FEHa31PdkSplQWz63SIOZJvQOty8wEhE7NNE/G3zy1niu
	yD+L2o8g/NMiyYxnP4uWokQUVA79R591Mdwcz36KNSaZogR2rSstRKZYx76EJHWZ
	C4CYTOqD+3EcdXRF7vlqIoYCRLtMKmg5UcCxXaQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2Z8yStTqB+QZQL7hUTLflxkqAofRqZ1tyIzn2AOjYNY=:epq+FTGyfoSM/NJCy7oMrkmCzLZKPGGsvLHH8XrouaA=;
X-ME-Sender: <xms:wYMQa98H0pUwIVC3ami5dWaRO9XobqrIOJTV-cmqe2zPwi90f8tl1w>
    <xme:wYMQa8iHovy_j4ObssSVcgSSmfF6LxdXT_DnywWz3CgUa-8V54b6rnpgsQQO_M9WO
    p38cLiNrvLG7dGLPU9tE7Mf94tB2gQITt4O1HL_snroWZkxf2Wic90>
X-ME-Proxy-Cause: dmFkZTG341N3fk74vnF5SHQlLNcmvmT+xpYx3Cw7YLJ6uTq3n4FC45Tgu9dhO+pPx/U7Uq
    LEDjc3A7DH41gxa3+aq7kALPKKgXXGrsU9YWHtGr9CpdOIWxdZ+ldLu7k6UdqUm7E7q/Xr
    efOpriUa3ZsOaxPJixrLC6899Muus3RbJAlg8DpRkHk9z0f5ZrliDOFU+YMk5Fx/08tERY
    muH/ugP8ao94cFoO6Oy/qoowKiaclG6GrP9Ts0f9isVSswwbuBW2SSlF/v0SU+8aEVrxqp
    V7TkIlJJq7+LxaNYyVYrlHJa7cUUEo969QBB9HKoN1z/ImspptPHlXKsJ8MfQ3VcPUb+uC
    x4oQYJXtg4ZJaAM4uw5fyhbf40rsquJ45Fg5qaXkDTHMNQXVX/3TPSHTm7/bD8nqIPXDMI
    36bKheOdN0/cIqUumLeWC58+DLoI5VxGZu3+8xdoL5hTnDDFoJIdlrmpMdYo1F+7HUilji
    UkIKPnyqGQVdQUixXPxgK3S++D7xnC8IcOkBX3FnaLo+Xg8gGoIJmVv03TwtU1UtvPWDY5
    G7g1OUY7yKfv1kij6ou9cZ7kjLPlY8XqS3LYeQTZBGLV+CXFr1ArnXv0HlHqmCSB4I0u1o
    iZm87ckro+xLgJJds7lhGl1F2BeZS7bX5QLspMoAvVGtkwJATJfAvmgB+zwg
X-ME-Proxy: <xmx:wYMQazL3qA5uxNKSuf9JHbu32qfyHIqryyLGpuVK9tloXuYBvYxj6w>
    <xmx:wYMQa7hlcRLN26TOI5oACyB4MVN-TuxQVrNUGMkTuwvdNkgWOyxQ7w>
    <xmx:wYMQa5nc-UM5908iAIoSZdRfjmmj7eFWB6WfHz9l5qL17089blV4KQ>
    <xmx:wYMQa6X5Kr-ocg2UCif48JyjZaQlRwnKFTOXoK6HQGwokLKxRgqpIg>
    <xmx:woMQa1_F72Bd8YDLNUg8VXhuOGgZ5iPxqjUYqYMbMMsIh-cd9jGCliH->
Feedback-ID: i3a0e4abe:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 31CE618E006C; Wed,  2 Dec 2026 15:46:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A1-x0njZ8fEZ
Date: Wed, 02 Dec 2026 14:46:37 -0600
From: "Cristian Pacheco" <cristianpacheco@fastmail.com>
To: "Thorsten Leemhuis" <regressions@leemhuis.info>,
 Cristian <cristianpacheco@protonmail.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
 "linux-firmware@kernel.org" <linux-firmware@kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "nbd@nbd.name" <nbd@nbd.name>, "lorenzo@kernel.org" <lorenzo@kernel.org>,
 "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>,
 "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>,
 "sean.wang@mediatek.com" <sean.wang@mediatek.com>
Message-Id: <92810cdd-200d-4a93-874d-a3fb227617d5@app.fastmail.com>
In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
References: <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com>
 <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware
 20261124 on 7.3.x; fine on 6.18 LTS
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_124701_983905_454E28CB 
X-CRM114-Status: GOOD (  20.39  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS

On 12/2/26 11:34, Thorsten Leemhuis wrote:
> Thx for the report. In case there is no reply here soon, please report
> and issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
> for a revert while  describing the problem, as this from what I should
> not happen, as explained in
> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.

Thanks, Thorsten. Issues appear to be disabled on that project: there
is no Issues entry, and /-/issues/new returns 404 even when logged in.
So I am following up here.

Two updates:

1. Culprit commit in linux-firmware

   Last good: 3c11e660d3a8 ("linux-firmware: update firmware for MT7925
   WiFi device"), versions 20260813113015a / 20260813113118, in tag
   20261019.

   First bad: 5a3f625f2e9d ("linux-firmware: update firmware for MT7925
   WiFi device"), versions 20261016232915a / 20261016233029, first
   shipped in tag 20261124.

   The versions match exactly what the driver logs in the good and bad
   cases.

2. The newer firmware in main (15110556531b, versions 20261126112940a /
   20261126113102, merged 2026-12-01, not tagged yet) is still broken.

   Tested on 7.3.6-arch1-2 by placing both files in /lib/firmware/updates
   (the driver logged Build Time 20261126112940a / 20261126113102):

   6 GHz, 6375 MHz, 160 MHz, signal -34 dBm:
     tx packets 33 / tx retries 196 / tx failed 14
     tx bitrate alternates between 6.0 and 216.1 MBit/s (EHT-MCS 2 NSS 1)
     no DHCP lease
   5 GHz, 5785 MHz, signal -31 dBm:
     tx bitrate 103.2 MBit/s 40MHz EHT-MCS 4 EHT-NSS 1
     tx packets 27 / tx retries 85 / tx failed 0

   The 5 GHz rate is slightly better than with 5a3f625f, but 6 GHz is
   still unusable.

   For comparison, same kernel and AP with 3c11e660:
     6 GHz: 2882.3 MBit/s 160MHz EHT-MCS 13 NSS 2, 222 tx / 12 retries / 0 failed

JB, Sean, Ryder, Shayne: could you please revert 5a3f625f in
linux-firmware until a firmware that works with current mainline is
available? Alternatively, let me know if there is a driver change for
7.3.x that the new firmware needs. I am happy to test patches or new
firmware builds.

Thanks,
Cristian Pacheco


On Wed, Dec 2, 2026, at 4:34 AM, Thorsten Leemhuis wrote:
> On 12/1/26 04:09, Cristian wrote:>
>> After updating linux-firmware (MediaTek) from 20261019 to 20261124, my
>> MT7925 can no longer transmit reliably: on 6 GHz it associates and
>> completes the 4-way handshake but never gets an IP (almost every TX frame
>> is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1 with
>> heavy retries. Downgrading only the firmware fixes it on the same
>> kernels. The same new firmware works fine with the 6.18 LTS driver.
>
> Thx for the report. In case there is no reply here soon, please report
> and issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
> for a revert while  describing the problem, as this from what I should
> not happen, as explained in
> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>
> Ciao, Thorsten
>> Hardware / software
>> -------------------
>>   Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W (1.15)
>>   Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2 PCIe
>>              [Filogic 360] [14c3:7925], subsystem Lenovo [17aa:e025]
>>   Driver:    mt7925e
>>   Distro:    Arch Linux
>>   Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
>>   Regdomain: MX (6 GHz LPI, 12 dBm)
>>   AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and ch 85),
>>              WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
>>              (WiFi 6E and WiFi 7) work fine on the same APs.
>> 
>> Firmware versions (as reported by the driver)
>> ---------------------------------------------
>>   linux-firmware 20261019 (good):
>>     HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
>>     WM Firmware Version: ____000000, Build Time: 20260813113118
>>   linux-firmware 20261124 (bad):
>>     HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
>>     WM Firmware Version: ____000000, Build Time: 20261016233029
>> 
>>   Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
>>          mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
>> 
>> Test matrix (6 GHz, same AP, same location, signal -44 dBm)
>> -----------------------------------------------------------
>>   kernel           firmware   result
>>   7.3.5-arch1-1    20261019   OK
>>   7.3.5-arch1-1    20261124   BROKEN
>>   7.3.6-arch1-2    20261019   OK
>>   7.3.6-arch1-2    20261124   BROKEN
>>   6.18.65 (LTS)    20261124   OK
>> 
>> Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
>>   signal: -44 dBm
>>   tx packets: 21   tx retries: 210   tx failed: 15
>>   tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
>>   NetworkManager stuck in "getting IP configuration".
>>   Packet capture on wlan0: DHCP Discover/Request frames are sent,
>>   zero DHCP replies and zero incoming ARP. (Same numbers on 7.3.5.)
>> 
>> Broken case, 5 GHz (control, 5785 MHz):
>>   Association and DHCP succeed, but TX is degraded:
>>   7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
>>          rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
>>          tx packets 53 / tx retries 305 / tx failed 7
>>   7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
>>          tx packets 45 / tx retries 247 / tx failed 4, RTT up to ~1 s
>> 
>> Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
>>   tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
>>   tx failed: 0, ping to gateway 0% loss, ~3 ms
>> Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
>>   tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
>>   tx packets 45 / tx retries 29 / tx failed 0
>> Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
>>   tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2
>> 
>> Since the receive side works and only TX is affected, and since the
>> 6.18 driver copes with the new firmware while the 7.3.x driver does not,
>> this looks like an incompatibility between the 20261124 firmware and the
>> mt7925 driver in recent mainline (possibly TX power / rate control,
>> given that 6 GHz LPI at 12 dBm fails completely while 5 GHz degrades).
>> 
>> Full logs (iw link, station dump, kernel firmware lines) and the DHCP
>> packet captures are available on request.
>> 
>> #regzbot introduced: linux-firmware 20261019..20261124
>> 
>> Thanks,
>> Cristian Pacheco

