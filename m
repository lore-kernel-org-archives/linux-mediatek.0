Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA4F606A32F
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 09:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2KEUISqd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GpTxfXKD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNWFhkF9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=; b=2KEUISqdejeSxu
	Jxr2PWeCfXZUffzqg2q7jt19QVnJVTHNX0s+CCeNISqyrqkCo1P74GOvggbcuQbL3BEXKVb8j/XW+
	Ko1l/Qqn17cb0vdxG0du2jhqxpdc6YT2ud/T+qNHXbJ8Ko5DG0VBD4mPQdPzK0xHbDKp5gZKlhIFk
	GUxC7zIHa/gZkhyI6WHf+rs5vh4vJmAZpclaNs3vuIE8RqirCmH+SbX8bJjfTvJRtTTzhHz2+I1NY
	h669OWzqRtrZrHhNsA2JStaod/rLfTMHC8zR4CdnXrGyr13S09AjJ8Gvp6qFhFWUcW/7eBh+2pK9/
	beSZsK2wtSdQHK8dDaFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDt5-0000000BMAi-1NjY;
	Wed, 09 Dec 2026 09:22:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDsi-0000000BM7J-2zLk
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 09:22:39 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aE4t1011748
	for <linux-mediatek@lists.infradead.org>; Wed, 9 Dec 2026 09:22:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=; b=GpTxfXKD67VOqqe6
	OLYYlxSeqorQtPWCteXTfEXghPhy+zCDM2UZzqUUzX7Nx+gnHmymNrFfW89owcMr
	qzHdATGp3RrxSr6NT+Ry5hrwWnCGwomQQRdMGoz5bCaMHDdVo22qm/9WBdbitDCf
	U19dHRqGpW+sGohKBax9INq7ZphSIlvlQP9tsQcw05S82i5P5PKZlqZRl9IjqrPG
	vj0cFTKsAkkSDq0U31D6n54CuvTccF5AzDtv1kC7yHuuWxWhspmGjo/46YHzBb6l
	p50IWNUgQii55pcTYdud4wscdMiUKwVk9Kk0Lvej2TCGoezcY+uXopsx51gRB3PF
	jkSyug==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresan0e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 09:22:36 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so2002171cf.3
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 01:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808155; x=1797412955; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
        b=cNWFhkF9w7ymlMWIea8Xs3ph4s3LKH4mmHO93a112A+E4WBerNdZAGT0cdgR2XxXgI
         4Bl37y8pMLaYTpvS+IMk/I6N0Ro+Ck0xE75Q72+2pnAzR4nz/Peydb4gubSxtnMd9Exm
         JJZnfb5GQArV6rgyulO8UZi6fedSM8ab7dRrASSQ1wFE4zBhtfGfoFFEBmEMLtAnGdVC
         hyuLuxHWHm7AWWgngyk3CLoTvOwiH0Q601jalG7BwYGDWBym9VEzxR5CtECcUUBKkpQG
         zZzra0kHi9nAnGm4xLVfXPFhXGgojqDOOUxnlBSGUFCi8kzQmHz4MR4WpEBbFhKgCCRT
         WX1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808155; x=1797412955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
        b=ruZDOZSE7FrtOLZUXvGkLqI0MKZ8A161kh8Lend9QdHkyginfuzP4m5kPT0HwEu3NZ
         Ck7fU2vNcbObV9lqNTN/q+Lp7b1Kjd8tcY7smvd9bAJL3W2FfRttMbgGwvnJl1bIjiZV
         UfgGdl6U1AmYIxScjVpj9pHPnTwb42zzt8SxH0Vj6BkpThvDjAwhYXSexefM65OX1Ei/
         7hrNvbNIuUW/zWqkwvnkDOgDZZ4wTba+R8MgdYtz6ToYyVQNiWlUUa83vs706ixvJF4O
         mYmkWPykG0n117cQqPtp3t2r79ZNBscf1iN+yIKaSpeoRnNMRDrOxGnG00Ijub/4s5d9
         61FQ==
X-Forwarded-Encrypted: i=1; AL+hErFzIfXvzEpapubtuGnSNHge9toRw8cw2gIA3lMgs4YZ/q3UbtpqT4Vjt2BxxTCLjhLb8IaUX3cuxyLjnlZ1Ig==@lists.infradead.org
X-Gm-Message-State: APuU4Z/lJ93tvXyLG8RC6C30xrAanxY2fdvkU1WGky/c3dquRYkKjb8f
	Ud3VmL/kKyAWZr7yud/M7a+v4vsXqujIcZEXrOb1iehMoVQhEgqKeM4iBqw7PSM9iLQy0F8J6xF
	UFAhre2vceqzqljqW/bg0NY+7Bpv0dF7KDIh1RJpYel5uuNyvY8TfIO/noxBxwNnULlNl31UrNx
	Q=
X-Gm-Gg: AZFdTZcisbrDwgjTr5G30jdn0HVv2zFMaIMOqw/vSeKt+KKeqTk3VvOXi10QK6ikXqA
	YB3bxOeVgPzEXmX3x+nD3eMfOHwAhlFTcveqD32XJZFKGNgXD9/A2et2WThgOlUbr6NExaTBK5V
	A8cPov2gIKGtUmJNNdFl6jWrtHKBXoldTXBveShVC488owzdGaLNwj3M+1zOYTlOFaS+ZaoTJdE
	m1LLkMdHONpK84Vcw3jSX6zgLToIyVFGf4XzLOULFCC1Gd+XfiRBLkORv5st9lGMsFQz1/mCwyZ
	kfcnC7Bt76oHunPPRKtAsDVCJgRfrw+f7BFrnTe2dWt5s09pC9TifG9oSrRdyolYZ+dnkJ7e4AE
	1gh3D9i+VksDYdTGpQHm9L95bEmW2MKaa8tOYzwviByRHZOU0B/LSS68QlLxlt+A+inH3HQ==
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr24787631cf.1.1796808154987;
        Wed, 09 Dec 2026 01:22:34 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr24787331cf.1.1796808154480;
        Wed, 09 Dec 2026 01:22:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf823dsm61939666b.37.2026.12.09.01.22.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:22:33 -0800 (PST)
Message-ID: <638c6e43-7146-4d27-9ef8-38254e4e5932@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:22:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/14] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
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
 <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX5S7PrTVLjjMg
 4cLjz2k0rBgYTLcOZMfSYjIVUtA1hpLqpA3xzyG6zG66QxouvPVRzRIc1VO6bgusHxm4ae9fDFm
 gX2EkvmxJS+SzBWHtq1FVXImTYJSKqM=
X-Proofpoint-ORIG-GUID: 4tTX4u3fNZK_r2mdnfFStYTPp62mht9n
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b191ddc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=mpaa-ttXAAAA:8 a=bf3effRWAj9pZz7wnkcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXxhyOHhGvPWpP
 4N3xf+P0FJnyl3Sso2l4DTXmS2ascg43X44oVMJURsX9NKztbbCh3UKAYPY8IN98xzFip8ZIOWJ
 PbIRRWmEnpv74lgLPl9z/lZ0sbe25e4P3e9ssgzETJDhhT8VnGsrJPViw/cVN7jKDQRejGRWJR3
 lBGQ94h5MrlQP07yVVd9UGNcfLhWW9INIjX1eXTCTwyGo3rrE5q8JXV8uClr541sMydYMGlseDk
 vI2iuXG2aqOU9OG2o/CfpfF6XgriFP6jnoK6lPSpqaW1ORl2xner68Dm5Q51NkNH6WE1B2xPwwL
 Iou7AsG4NzcpPSCsUZgKjBt/N2GoPLwzkc4xM15gXTj5gXrT1RFBYLCwdRr/0dBFTrnaqmGhrm0
 XY3UF9Khong3tj+Gprn77uQ+Bsmw516TX531XoTML2GGu7GmQWNIPxZ5+UO0c52JXpwIP0Qz4rk
 4PXDTQQVB6sZqYD+KAg==
X-Proofpoint-GUID: 4tTX4u3fNZK_r2mdnfFStYTPp62mht9n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012236_769156_C425111F 
X-CRM114-Status: GOOD (  15.79  )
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
> Currently, the primary interrupt request and work initialization are
> handled inside the backend PCIe driver (pci.c), requiring nhi_msi(),
> nhi_interrupt_work(), and nhi_disable_interrupts() to be exposed in nhi.h,
> and requiring struct tb_nhi_ops to provide an .init_interrupts hook.
> 
> Since the interrupt work and ISR only interact with NHI core rings and
> locks, they can be made entirely private to nhi.c. Backend drivers only
> need to discover and provide the IRQ number in struct tb_nhi.
> 
> Move the non-MSI-X interrupt handling into the NHI core, drop the
> .init_interrupts callback from struct tb_nhi_ops, and clean up the
> declarations in nhi.h.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

[...]

>  	/* In case someone left them on. */
>  	nhi_disable_interrupts(nhi);
>  
> -	res = nhi->ops->init_interrupts(nhi);
> -	if (res)
> -		return dev_err_probe(dev, res, "cannot enable interrupts, aborting\n");
> +	if (nhi->irq > 0) {
> +		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
> +				       dev_name(dev), nhi);

This renames the IRQ (which is fine I suppose, but it's an
unmentioned change)

> +		if (res) {
> +			nhi->irq = 0;
> +			goto err;

Sashiko warns this does a nhi_shutdown() before init()

Otherwise this lgtm

Konrad

