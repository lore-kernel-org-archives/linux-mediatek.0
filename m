Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A5E606A336
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 18:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k0cWAJLZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWL0JfCT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=k0cWAJLZoai9X9
	klNFF2Fzzt7VcvvNLj9gxr5OqO1C/CWr+cIiZ42h1Y23nnrcmy2IMpfOKXzZ6VK6LFmzhHet0A9zv
	oJW2yl/aswU+nGe3AbyZzZKx08cxDdFfGfXuVA2wSUTRTLwmRsHSly9vvLaHgsnEUofGAarC29Zxi
	MQF0e4p5rG84Pcakq/8UY3jhmG/nmmprAKfo4G5q9mA+SiXTCnTxCd4H/Ban3pRHMv+V7vHilhXz2
	8iBgC98UmPQ8/6waSSSVGrWc2IZhpvTlauJNiUlqQEXg4XhLkGM6sz7fRT28AgKa6xvo3f/tZ2ajo
	7KdaJnXrWoDJLWKFmLkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadhQ-00000006w9F-3z2w;
	Mon, 07 Dec 2026 18:44:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadhN-00000006w8K-3CnF
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 18:44:31 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVhuF062859
	for <linux-mediatek@lists.infradead.org>; Mon, 7 Dec 2026 18:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=DQGcE642x5ielnhh
	QFcQ9aZsxBytqJ6qmhHrifW3mp9Rusx5eRXwFeO3WAWvZWW7oAri3qC4zgNUNEIF
	zetHukC9ddYex77mOk15LoDHcVyPHtRPSrNTt7+Kh+Pvo/ZaVfUBqsLKeB/VS3BU
	ySYq9yJlGw/tIf3KY0zXUn1pyCQcIJz2tjFsuak+epzzYDQM4ovIH4fdGSXT/tFA
	tBjxUCFLhYkb9e78PSYZmzNvttHoZkFSr/mpy3xW1mK3Fua2rT6bo7eLjbGco4su
	/9iZdUlyKuQ7XkaLagGdTHNaVlf5uO45CL2IM1L0qct6JkrEyonV6hVdjD1BdOaR
	d5dWSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh240t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 18:44:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso525625385a.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 10:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796669067; x=1797273867; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=JWL0JfCTHbKIU+Kp5EBjvrdBuMKYbx494jHyrh7712GM2mA1MuiShpdyzvyZgKu+qe
         V2veZ5f57r8yO176Kt5viNeoY2SXVSFmUkB8aQfbQOY980ldbkqfiDhFVmABpj0zchW6
         oduV9n9sH4gNCO1zXzHxXfJyHaOLWyInfEd234tX0vclfLkrO70LPvlyZQtAg2h24BSr
         fLaptWE8BEwkIZpRfCjXcQWqngM4UnfnrcxiqJo0YqgfVsoAREv6Mvkpza0Y6a8K75b+
         zE5639D9KUXRMdhDFO0PT6pOAMKOS2k4owgiQiTSoZpvScGSGAUdkLVBtanonn5ugZni
         xM1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669067; x=1797273867;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=k4zuBocCUnS9VIs5eit0TN8IsypT5XGzDG/PaJGY7eS8KPMmVZFiyvKT+VxQMhYwPy
         x7o6AZAfIQxet46hN11QtTuGBDEzRFkoyyZxPuTq6D7w2AMROKxTVMLHiLHmh7xh7TFT
         VnDzTUdfk+69eI/aGm/6GxoUlSyVrQuofKnc0f0753jH8/6fcwlo37PMJb/RHGTxNzrL
         J5LQSrHJFFMhIYg/1ZTxKssNnONpt2TBft9+m4qbWCnZHSEv2lK9Gxo14M0OqyycThSW
         HG2EYcQNjAAtNqCKw1dWbAyK4Tw77ga6MJXRyFGILcTW6mXayLQ8b0PEBXmsqowD0J1g
         QwBQ==
X-Forwarded-Encrypted: i=1; AL+hErEzj6xI5edG+hdsW+bWzXBXKZfD4hoWaYf3+crr6PuCUt7699MY99tlB5wMX3/tcANL/+eZe2dLXOrX2D3C4A==@lists.infradead.org
X-Gm-Message-State: APuU4Z//pRVSIV2EZnveoU26QtfLVvktPFgCtglh5mLHk6Z/moqNc4ct
	stRsU3+IEBJY7RWosRwtiTX01/KcCR21PFgb+Oe7OF5zwFDc/2nBj76gsJp3FD/CxdSDDcLGB3p
	NykTq06q78yp5lFrCLocNfG46KVWYvjhE7pPMQgSpc8wYBKDlo3TGbaxQEEKFCiLch6qppd1I3f
	Y=
X-Gm-Gg: AZFdTZczMQFehV5NldXcBDpInczvYhGFqIGWxDGDkbO5wJ6cIEGubo79BBiHaEGoXDO
	2ar2+U2mv8iSYPn5mFmlpOL7SWw8ADHNp7nvUtlyu7KEXr2ZTeANlxIhywZ9LknbaYFExNae2Nu
	QZGcqMyauYG8i/YNR2ZyRea2+F7WfECOJvrPC1XGIIoMGzgRpZ+G7Mq3Wch63oWUTbRDKbk2ivN
	WYOYIyDDiOAW9BHa2iZgnd4foL3z8lgYImkrAB25RwPVyclOKRMfXCC5uYPgVs+pkpbXmQNfSSa
	ZF4+PHzm0JIAhW0FWMHe29AfLPxq/85+j1Aa6oK9nGenw5yVMZayucjgNLZ5cbkhe8EaUT7HHz2
	hL5s80ZLUH9IxcUrHz1SBwegYD6CKklACk2C4Eo1C6Z7Z06ZboO2KMMBLmuDvHn4+y37C4YdBln
	D2dgst5PdpMvGIzUClVWmNdoVgiVZY1QWZaq6xGJD39kadgmILLv/+8WrHmsnzjmI7phB/gIzRg
	Xr1gTfjSg53Yaqgm7R/pjnZczVwxNNZ0nhkrDFL5w==
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690788085a.45.1796669067334;
        Mon, 07 Dec 2026 10:44:27 -0800 (PST)
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690780585a.45.1796669066747;
        Mon, 07 Dec 2026 10:44:26 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm111023866b.7.2026.12.07.10.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:44:25 -0800 (PST)
Message-ID: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:44:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>,
        Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou
 <mengyuanlou@net-swift.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NISbyav4Vmtzk7x7gJsi_sGikjIqdspS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX4IDXQDr1WKBZ
 yoQd9atJ78UctUqQAVBPUsN3JpILTaeRVI0hlF/VLhqsqhEq1N0IeF3W7R1df2FwUJdy4OZU4qs
 Ax0jY0RbHdzjRPHxD4qJ3QWtuK7gxs4=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16fe8c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=cVjT5PipJKXvpAtJYvsA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX1Gyx7xWQh8AL
 6s25fqnW1euqwHtgE8mx2MYz8dPuEA8Nf5/nsH8Bld5X8K8TjY1yfmAPW8jbLqHAUyn2X1xTW+s
 HfwM+wmwUWHQJIDtaa8DLP2icYwfzsbKjN2VZhpJVQTh2hAq/dhlC/8Y5w1LVasCHtnOxsuispa
 LTwWZjbTgkYGESM4pdua5qeZElug9GyhI980VSz0iEsE2dpmF2wfGoK7Cff8++50y32K7nBSgkO
 ckAIfrkkD08iFFgghloA10tzpu+BfC51q8v4R7G+2PQAnlYBXJkgXhKO77QVRFgndu7i0kw6bVe
 qPuCxaQepv54rbiXRGJOj7detmsV26PfwzxNS19wLI+k/5+omq5hstS/YeFuFtjkr98fEu4yQWI
 MbCeF0+OP6jExMmlkd9+9pkkYbWei/WUhhpTmkeeNsil4ADNHKzYcoPM17t7Yn1C2Wlj8E/Vrac
 +TyauKAZd2z380fS21w==
X-Proofpoint-ORIG-GUID: NISbyav4Vmtzk7x7gJsi_sGikjIqdspS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_104429_911421_D1E06574 
X-CRM114-Status: GOOD (  17.25  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 7-Dec-26 17:48, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
>> struct device ptr to enable that.
> 
> ...
> 
>> static int register_device_clock(struct acpi_device *adev,
> 
>>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>>  
>>  	if (pdata->fixed_clk_rate) {
>> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
>> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>>  					      pdata->fixed_clk_rate);
>>  		goto out;
> 
> I'm not sure about this. I think for pure ACPI device we must have a platform
> device as physical representation. ACPI device per se nowadays has to be
> considered only as a virtual companion. Rafael will correct me, if I'm wrong.

I believe you are correct. acpi_device-s really are firmware nodes which are
also a device for mostly historical reasons, but acpi_device-s should not
be used as parent-devices since they are really firmware nodes only.

Regards,

Hans


