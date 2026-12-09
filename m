Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E87606A334
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 09:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DqLomiMw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6fTfh1x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C+z0+gh4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=; b=DqLomiMwoA0l2J
	NHtqVzSX5jeQxr8Us648w5bk2HOSQ8suAfBuWIu5getIUjV5Byf5CSMW9okaVAdRvhylR5v4q0xll
	mYrvh8D1rjz2DeRpoXRy9ae6b21Hgjvgu5qM3WCotb/h6hjUiQAHYsHzNz1GevLQaGeoPk3ouyqHd
	KH+wWOCemPreBhYaR0NZlsLyuRInMA2INz5FG/hFlzKyQD+E3pdOqPyImxuOSLU/i1ttawFdYYH1A
	wvaFAn9gE86O0SLVvDbYfLib6VWN0VtJyu3+lSBjWrtTf7FVuYZZW1qTt/u4c905N0pMPyAezFhBM
	EH33nhg9ZI2d0fLWE+5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE8p-0000000BQDn-2i5r;
	Wed, 09 Dec 2026 09:39:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE8e-0000000BQAr-0Vyn
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 09:39:14 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aY7V709068
	for <linux-mediatek@lists.infradead.org>; Wed, 9 Dec 2026 09:39:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=; b=N6fTfh1xurnOeY4s
	aiF4az0SCq0ByoXqawwzA+KgRCx5LFbfYrCKD8TNTezsSpS0suwqw839ekkdAFlV
	++Me+Yzs8tMmIf/8pVaWacGxo3rByTTTOVeC7ul+xDoBE+9TNSW57ADV29SyxVCZ
	u1L3FgPCrRgaOwl6rbxOgCzHIAiMT6+GqyuJurhldQKbtXlrOzE6o40WWgBB8uIv
	vaTazsoF6L9UYJHAlhK6u15knqQvu5jr0457WdX4///511lLDJRbZADgRoEfJ5Wv
	b4xSqIhN5J3d6kpf/Nk2yN3GbUYnF8a/a8mgjTSQ5GFFcxMJbSydY5pp9KauiM2Y
	4dJVHA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92p98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 09:39:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so2028621cf.3
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 01:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809142; x=1797413942; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
        b=C+z0+gh4TXwtK0CQtxAkJjTW+DQOSW0LnZ1tpuUhF73+LxQy8K1VyprTD8TmpJ6+DJ
         3IPfekWG78kPJvzh65apCSo0hMobaTeJHbKDIq+wXiIYns793euVOIFQu1Dirqf06ieC
         EPTLXyyRenW+/4F9kZmbQRckZ/rE2Qb4wDqvFNMV5WZFXoCGzEmuObkVQkbLLTav5yq5
         0VeWsL+K0RZCRnSF6CA9cXPl0IXmhQUEqz++2ixyirzkJmn/ognChpQyDTn1TjIIpTHr
         kWAPYLT8M9tKChifShzxYcbm9BclGe+q0ZjnYGcBvcSstRhLMei0hQBhqOlsquC1pybW
         c41A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809142; x=1797413942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
        b=bTczialnfZxRAzWxKuMWcHdAIFKj+KbddqzTSxpH3BZHVqaIgRcftQc7+XRSXLxNQ9
         vWtsBHMiZjp4+LfCyqCP6TXD+yViskV+EslRlVFd7T5kmapB0I5/wtBD9QfSEQJ8LHjE
         /997iHngUS4epPvPHooWZk2nNTttraBSbPjngTMSJ/LQEsUSIDba4qdKj2kr2LKGlUq6
         +mvEQnZTP7J2IOAyLLwANFyDEyTj07o2HU+p+QpU0PlMVHfyfpSKpixpKgy4laoZZDID
         SCkLgasoD3IGmJ0q/VzPHZWacx4qYysZxNGWZRDz+0s8Nm0JD7zpiGMk94ad63H2MY55
         Lh7g==
X-Forwarded-Encrypted: i=1; AL+hErHBQaMNsUItnW38dq5VVpLiId6/mxBPlvD4+8FPv1azuVLFxMG/sbjyR+Q6RC6M4vW+BkmVba2kZWHC4ycP/Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z+W6dVEISlfl9U0HSfkmlz8e/e4PgvMEZDAtnVXgE9AQYWDhWkN
	3PWA2DJCg16E0a/BTgnOTXURQJaY3wa9KulHojyZwdH7WrbBIz0W4IhYm4MMrKuwL4xMNZlSTiD
	NJbjj6sz37t/qHihWEnDhYU23htr73VXNbQvlbezo7QJ6rS8LK2J9H6brpzgNzC2f/VKAdj8to1
	0=
X-Gm-Gg: AZFdTZcyqTpQlzi53MUVu5mRTOHCSFIkERM/0fg+6WzDA3okOQYaNTBf7DpurkBoJiG
	fuJpxy4oLhJsaQ1d4KD/CCRZbeTBz+BJPaFoAU7OTcHNZiVeLXByXeCrKapYe1OLq+iXDUwriDl
	YKTmbNceATCnkzFl7DCW2vQYkzjNjcCc+rzPrJYdMfuLdqj6HuQUkTgeECStkY4c9mHQmOft0bh
	DOuGOY8CON+g6x14F2dLvJePrh1BHfIWhenZaL6DjkcI1p6TrFFH6V8cWf2NbkEcigYbS9lxJay
	BEX3u0p3x1btdAzn/qAJeNazQZcYgdpidiavQxEDyikVjhbETloH5mdxmeKD/yXwYcjctUFvGCK
	05Y5dxp7aRBIPSt7P4eVmaFr5mFl3pqzRu5tpQ7/HxM8Noq3FdDhL/3KAYJOjqfPaJYGBAw==
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28628241cf.2.1796809142011;
        Wed, 09 Dec 2026 01:39:02 -0800 (PST)
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28628031cf.2.1796809141374;
        Wed, 09 Dec 2026 01:39:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm64833966b.87.2026.12.09.01.38.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:39:00 -0800 (PST)
Message-ID: <f89acfdf-717b-443d-8169-acd0be52aa42@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:38:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 14/14] thunderbolt: Drop WARN_ON() in
 tb_disconnect_pci()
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
 <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b1921b6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=RrsV2TEJT9L6CySx8DMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX8HHWuYCRJ+fd
 7fcctiosUXTWAsDeGOanvc23XIbYw82i49n95+/FPS38lQtv9ZcF92eIZRcqUc21ma02nGMz4gx
 M4UgvNFZVmGY+GLKjwVcY+ChgO0aPlfEoPy7G1aaymX1ngsjEkOq8Zen05w14eVVng/N+We+r7D
 Ym3O80ecfN+CQR5fGItodVn8e8ArIrtD4aRd8hx/oMg0BpVYsOEX40sZdb3QmzOsrWtAdDIrNwK
 D6qYszAN1gFmT7F5z+RKzifRpP7lOYYzrB1H5gLjiz+rCbxaf56CQWu725s9zIXg9tswbP/DhYN
 jWSzG/J6OCx41Gy0j02pw6RfPQuqC5lmmGjGxaPSxkgu4AcGrbfaMsprvqTHtSax2egO7QY45ot
 WAuzg3cMlYNnNYn3hXH1TauOQCr6mb3RXaIDiQSfJu1XCXZwL688AMLVXPYhVoHEKTjXTuoMz1p
 cdET4X7m+38rgDMCiMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX6SL7Bu7SWpTI
 fUtrQ7+jh4tbfB1ji+T5oDXy22hhvrQ+4nOFKjVBMf9wO0dZ/kzHtWy01Z7uayddmscfa4X1+yG
 VhgnBskpwYwVw/GE4D4Pq+ODSInf078=
X-Proofpoint-ORIG-GUID: XMBEw8nqmtoDoqDy-pOfKOOwBlW5KrCa
X-Proofpoint-GUID: XMBEw8nqmtoDoqDy-pOfKOOwBlW5KrCa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_013904_272054_B9F462D4 
X-CRM114-Status: GOOD (  15.11  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> tb_disconnect_pci() uses WARN_ON() if the upstream PCIe adapter port
> or the associated PCIe tunnel cannot be found. This triggers a full
> kernel stack trace in dmesg.
> 
> However, tb_disconnect_pci() is invoked when userspace deauthorizes
> a router via sysfs (writing 0 to 'authorized'). Under dynamic runtime
> conditions, an upstream port or active tunnel may not exist.
> For example:
> - If a USB4 router fails to resume or is unplugged during system/link
>   sleep, the disconnect flow may tear down and free the PCIe tunnel
>   before userspace deauthorization runs.
> - If PCIe tunnel activation previously failed (e.g., due to link
>   training or Type-C handshake hiccups), the tunnel was never
>   established in the first place.
> 
> it seems unnecessary due to it does not indicate a kernel bug.
> Furthermore, it causes unnecessary kernel panics on systems
> booted with panic_on_warn.
> 
> Since -ENODEV is already returned to notify callers, simply drop the
> WARN_ON() checks while keeping the -ENODEV return.
> 
> Fixes: 3da88be24997 ("thunderbolt: Add support for de-authorizing devices")
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

