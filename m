Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970AC606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 12:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2OgvaMm3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kipAgENa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNZ/i+Gu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=; b=2OgvaMm3O9wUCr
	x4VhetitxKVrxpBJVakggZFNM0bYrbN0OdYb4qQFg3bO+liiSc3ThMpET3eIay3W0mqGSaXSHd3N4
	cbdfNxpv3LN85BdSI3C4W2197YwX3m6pJoqxDDeHxwIIvQ+iS9fs1F8Kv4uGG46xTXcjN3CE138DD
	l5SXRbkNyoxu8biK/TQWggwvgXtfdoC0E7IzKzETgANNNP26xHp4YJJXl+RadiVT3ZI2zoNOoO2cz
	x68RYLQSbd9mg9lG7vONpuKNRguzF5y3o+6v37wCS7nT4NrCEb800BSwEQOkcPTWwkkkon6Lu/9rM
	258h1Y6lQ/4L6/Hvx1Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd7a-0000000ExcP-3vQB;
	Thu, 10 Dec 2026 12:19:39 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd7X-0000000Exb5-1qRu
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 12:19:37 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCnf3749405
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 12:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=; b=kipAgENaISJLSI5Z
	vxHyuuwLegpMeWPTz1CDY4hSLInP129f7py0HXtpe2W+O84dPcsxl5ehqlDLVzKZ
	kcPFvNkgEP1cnOr6zLB+vum/B1WsaMW63VacbMHzUb4IZfKFFPRPgM0Lg5aI5Kck
	kAL1Zk6pQf5r2vWpu8rJ0nSauBQZcA8xt8kftj5hWnnhfNqv3DwH+3pfIWkezMHS
	BaUPKbAsosAwLgl4d4RR6g/Le9bvjtaEwT2ESY6FKWbwkbR/hV5Re6iUzkWqio4t
	QnsC7birU4zwBkN+l2kl7QKu2E/45jvA/gPh1t1a7B9QBxn2wg+rg5/96Byxy6vc
	vIQO3w==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnph2wm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 12:19:33 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso26080241.3
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 04:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905173; x=1797509973; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
        b=BNZ/i+GufIfqCNXEHPIHgrokaJ81CH9b/rVhYb1WCdwT41zuEu5tRoqgIYHtKIrOXZ
         SlupQpDFF4WUJQgPsI+4mOmWe0lw8KwwZEY0ErDe8egHjGM+ciVBNybdr9r70T0plrOC
         4D2tRvQBgP+tEWFGjk746+lRg23OxmcrLg0ZqH6oJdccDbKIj/0JNGGzMWKNt75NwtMJ
         6KxxrQHzklMOg4MDaFtYmUOVI4NPcKJMdt0V8lJGr4BuNG2Fk+J5HvQttlVHAh+kcITJ
         1wN5eXnNip6/pY1ZlaZCfctuSbqwGYnG8U1G+dvPPT+iwpLB6s8Ie8xCZ9Cvx7AIUeLk
         gWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905173; x=1797509973;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
        b=m+D/hXUE+TKmeoEsMSKCUw/kyLiwXnsEmi4sUU54sZwfvjRavIUjJWWxH8xrPjEvaU
         7ZpG7+1lLhu5jsilron52r+H5wFMT7OextqxTGiU1ptPcmVb5rF4dEzFLNPcqVnxv5mb
         gBXeybH5SZAY4D0PYJtWdqHjAA01/5NaYUwfrdGdxaqTUW4dY6obPBk2kFxfQ6HO5NTS
         bqfUZgAUheyPDeG+264HbhpaqZHWRshifQ4V7/BMYp57eRMY9BWFmo83l8N5szcSCosu
         O6jWZnJfWvInCScz50DnGEA0VE+Is1pHC2YjzjZHx0XGyx2pzgShDKFLHcJqeXaSL4GM
         m+1A==
X-Forwarded-Encrypted: i=1; AL+hErHvTvWLEbBbj0C4wgfNj5FoBsn8wc53WOwUq8nkOfDdn+4U4XeR6lNqww78EHERh/S6CQbszrAmVbY/cc5b/A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHjWFf+tSlxUFaC+KFBzpeqTjuXMTr96W+bTCWaS1bFml63BACZ
	/sCbbwbbTRlAn1kI4sfuoCYvfNeL9uXPEd5sIxxaq7ILq0i8tvfzgFYa/VJu3Cd5XrdBMpSPI6g
	PvRYh0NaiqMPDxlhqaS6sV4iNXVcyymxoMhk/1FHRt/9sGbUiRfcu6lBdeGpIfPHkialsKqfCMh
	o=
X-Gm-Gg: AZFdTZcPQcLwvQ2sHiI0I9v4MuypsXAo9UTtgZoaGo1HuGlApgPrOYSTNkoNrLV7f1e
	zub0bhWw/DlRw1qJC4T2rCOwMA0QhhEVKw3exg2MLCIY/FFLMVNr2k5PjcsURpA49gTLAMdr/Lj
	UJQMrR8jqgeE+kYSCBiUldltm5gILP+QOGPT1G9ah9bBgpS1kf4nXOwuv9Ich9nZOQXtucvTqWE
	lZHUo+3XVbRxTh0hL69Gx1UCbGtehJ24RF/ryycx5cWXVYMAHLGoFzGr/thMOrLPPCqN+2VrSTn
	WosC9EiIbV0LcVJZtdL5KmvzruZJIIPhH3pWt3LFpjDSed4uJzspvZlF2lkAJX+Vc6WxFmjRCNX
	aOYGIVmyyg7Hw/LtyBacsK1vErNIPEq12xLB4KJZnxhmNoz/5PC58WtViZpR3wRkXUPrYAlk=
X-Received: by 2002:a05:6102:6fc3:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db5018cae9mr3042962137.3.1796905173036;
        Thu, 10 Dec 2026 04:19:33 -0800 (PST)
X-Received: by 2002:a05:6102:6fc3:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db5018cae9mr3042936137.3.1796905172537;
        Thu, 10 Dec 2026 04:19:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm183145466b.22.2026.12.10.04.19.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:19:31 -0800 (PST)
Message-ID: <00a3e05d-eefd-4fda-89b6-36b6148fff5e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:19:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 06/14] thunderbolt: Consolidate domain and NHI teardown
 into tb_nhi_remove()
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-7-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-7-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX1V3qNy7LpVcw
 x8GR++Iw1ykdD/EUkmvGcDZkh2CXFOnA3CYA/D8YCMg16WYcKigRxI15k2iqt2CXtKVAxL+c+Pc
 OIqaMf9KegNCjd/zrynRzRK4Qb+45PAh3am2teGTilJN7QOL23EEx4T6EL3So7NEXihRM6Dlwp2
 EXvWyPwWa0/pc8atdL7uxwHCDjUFPVHYhAGFhwNSYq8LSrqO1b27QIhqcs8EVDDBJbLh9nhmD2W
 PT9t2plVgVpTCk/QUkzbSvU9g853E8CqHVmjPIYRb07hmAOZXAGoRt6xVkoWh92PUxeQ0cnS2IM
 XLOzY1VA7IUVsAw+Trmq+DwzsH1pkGhqekTFUUWlSEBlBChbt4KvYsK9r3Vkb7N5Sg+NN42OoZl
 7PnHb946wU9+vt5yKyqTqr9ji8lTLAACTIisVW3tV0lNS4L+7p96Zi99SxoD6igbX9aZGX7H+ti
 lJXT8kR3SZgO3S5U4yQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfXyrgah/vnmtZj
 rUaIyZX9y7nb44hOaqSpMSmP+Jw7OI70xjpCvd/iWplB4AXk/TnNJe6ZjiZ3FiPKtVt/xoId8Bs
 VVkpb8854Mnhzpwrm8KLQyHP+v6lJY4=
X-Proofpoint-ORIG-GUID: K1pWc6UN2v6ePm9tdyMcF1OPUN5b-fP5
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a98d5 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=mpaa-ttXAAAA:8 a=z8MidYAX7OwNVtnhFbUA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: K1pWc6UN2v6ePm9tdyMcF1OPUN5b-fP5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100048
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_041935_590198_F0D8262D 
X-CRM114-Status: GOOD (  15.73  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, the remove and shutdown paths in pci.c manually do several
> core teardown steps which breaks abstraction symmetry with tb_nhi_probe()
> and exposes internal teardown primitives (tb_domain_remove, nhi_shutdown)
> across file and module boundaries.
> 
> Consolidate this teardown sequence into a symmetric tb_nhi_remove()
> helper in nhi.c, and make nhi_shutdown() static to nhi.c. Backend bus
> drivers (PCI and platform) only need to handle their bus-specific power
> management before calling tb_nhi_remove().
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Sashiko has some concerns:


> @@ -568,21 +568,11 @@ static void nhi_pci_do_remove(struct pci_dev *pdev, bool reset)
>  	struct tb *tb = pci_get_drvdata(pdev);
>  	struct tb_nhi *nhi = tb->nhi;
>  
> -	/*
> -	 * On system shutdown/reboot force a host router reset so the
> -	 * connection manager asserts DPR on connected Thunderbolt 3 devices
> -	 * before the router tree is removed (see tb_stop()).
> -	 */
> -	if (reset)
> -		nhi->host_reset = true;
> -
> -	pm_runtime_get_sync(&pdev->dev);
> -	pm_runtime_dont_use_autosuspend(&pdev->dev);
> +	/* Restore PCI device to forbid state */
>  	pm_runtime_forbid(&pdev->dev);
>  
> -	tb_domain_remove(tb);
> -	wait_for_completion(&nhi->domain_released);
> -	nhi_shutdown(nhi);
> +	tb_nhi_remove(nhi, reset);
> +
>  	nhi_pci_release_msi(nhi_to_pci(nhi));
>  }

Should pm_runtime_allow() also move into nhi_pci_probe() now that
pm_runtime_forbid() stays in nhi_pci_do_remove()?

PCI devices start forbidden in pci_pm_init(), while non-PCI devices start
allowed.  Leaving pm_runtime_allow(dev) in tb_nhi_probe() silently
overrides userspace power/control=on on platform NHI devices (commit
"thunderbolt: Add platform NHI driver"), allowing runtime suspend.

Also, tb_nhi_remove() takes an unbalanced pm_runtime_get_sync(dev), so
callers must keep runtime PM enabled on entry and drop the reference
afterwards.  That contract is undocumented in kernel-doc and contradicts
the commit message saying backends only handle PM before tb_nhi_remove().

Konrad

