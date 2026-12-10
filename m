Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08914606A32F
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 12:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qtC++QzI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcH8s6je;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LlB743RA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=; b=qtC++QzI7oQfpy
	nm0yptGMLMqvJ+V8ks/RZQhApO0Axx4/1Wh7kWGRZ9HMspPohczvazP551mjZyVxes9TloudaCSMs
	2Z8wUiAcvj4nI4WIyIQOY5ifSUotlT7pDpY24EjZ2mTYR/UdO8PG4p2n/7RSCu0uiLbxKnYRzFJts
	GD6MHn7enF0r3Xus0gQgbNEMrbPM/ZEp14v4WdQbQl2jwhHHNJhTuq/7uoadL1Wes/x20Ue9n4XFF
	1x78kfORYv398r0rJB6c4fiSA6bUd9yochpq25HSjJND/oULEkkL7Bs2YWEabRJ5sEhcaItmWPqU8
	iORejaCBdhzBn7gqlPDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd8v-0000000Exxr-3CBd;
	Thu, 10 Dec 2026 12:21:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd8s-0000000Exwl-46KC
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 12:21:00 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7O5mt099152
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 12:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=; b=CcH8s6jeBw9I42Nq
	5tkXSpyJZf4rYizGczuvHVyxeg91kvLE4TOf4z9STrfgdMqloq1NM79ByOI4qU3r
	8JetVkxjqcEOoLmr/P2PJ5ZezdEWOwNHaKPjFtVolVwrTZU7TLnPcZYy0XbHPBnS
	QMG8iSp/H2IXGlmVJc451l8HsJCRjsfOoeGe63m609kxjRTB+QuVQhNG3ztcvzU7
	xiEyZqlhsK4OVprPebSpERVJe5HXAQaAFYdjEW/4Jz+BoJrg95GAW6LI0w0pEBEO
	0v3kqA7zRupCqWWsc2TPKOXyXcSZnezcXMTacETXZIV8t7j6l2UDyMZcklbbkRT2
	ZUtoVQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngh4ha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 12:20:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949664eec1fso49323085a.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 04:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905257; x=1797510057; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
        b=LlB743RAEZQ7j9lsbWncKXRl2P411Ki56y5O+4kubjDhUQDNpsgZJ3vZQptlhOXuTJ
         o7g9yCop5Le7kUeJzG/FJbtZOATOEZXcJxIl0Us/hKvtKPonKVWPiPJoDeYdy/l7gf64
         1WfNonpf8+xuLgJrzGtYEYXmMik98oeUHNnmDYiFsAVS0CRjWfJ4YmyQgAhwUfmsZADF
         lRhvyrcekZBVO6Kj3JsNtap1ET0L9UlAmjxCXx4z2Bh7SaujejXwpTX9Tnp2mAou0Amp
         nwMdEm6Er56fR3b+T2AAOhoW84Hs9/8RTX3S9J0PeBz6zavxtz1pjuhN10KCkoiwbmDv
         gt7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905257; x=1797510057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
        b=tKVaYlWcPISRATS8jNn6y185rPlbtV1hIMUM+xqcRcy5xwYmXn4cnptzOl9/mnPGGC
         VuPw1GLvKkvu0A2WPTJSzf3avcfSGE4oDojd0+SdfTgW69MRUbZTKQ1GnFXzh20wSCIi
         fFgJZ3mIgVVOQzhT0dBczgQOQFwCSvYQWk50Mtuy/MW59YBdqLqmofCNiKziHTQpzH+N
         AXpkCkEZYccKvU+KnAt+cZ3GqLoftyY3Gwb4S8t5f0QaPutRA+ju1cNsQ6+Bn2s8o40i
         ASDfQqqa/2GrRSWZtST927xw+KIrPqWNhwkV3t7ztCH0IESOOu6SKpumA6THPCfieXcn
         Lu0w==
X-Forwarded-Encrypted: i=1; AL+hErF94kGY9LkElrymcIANx/vTfjno4ICWRN8+kC0T+oMyTgiW/n8YIo5np9YziPAYrW57/xdKT5fDxdTvsVLkMA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/nBoTvKiNWmln11oUZEr3Y+NcDBatvtZ6rWt2ZNuLmLsEHGzBs
	gRg0kcAT9Xl0SrIfS6A7wjXJsFuFIdcx8tcb1nLIMCOEoZjzO27ROY7iInaY4si7pBe8pa2PGm4
	Qz8egDey+pwjpMhnTQHNGve6eqJEwqFIizENOX7L5SYzePFUZhmDN1HyQLnbfMHVc89A98njbtd
	Q=
X-Gm-Gg: AZFdTZfoUsbpMw+//Pfc4ICBzenBPiJiK7QEQxZE3zZ6YCpLznbIVoYwyq73m+H189D
	wm5+0RH8GdVBl46Ou/FPlZw2MgskXCrRf/o49pti22Rps3lu1XZesfXHYK6Nt9/to8s8XqoUzIQ
	H6RTuANIOp/wNRJwg2UPfchSfahd48Zsys2rliKotcTs3FCCFx0UFTdE/5hYlOL9GQi7e+kX0RO
	SsUhctMUHg/dFDpp1N5h+gABnIhzJdNxqLqfWppnBgsLWbvaev37c7EggHYi4cm2FkdaScTzcqu
	0pY5XTWQjZ+k7Q8CyqvbUagwhoeAuknvBDhy6KeEvVLxYmMIOf/Nx/WC7hld1iMF/UDz2JVmrUZ
	lY+CTzat+2NI/MeFgTxADpsqgQNCOOni4RDlI1PCbP1VVkiLz1da3tKCt8GX7NoneuCcyxpg=
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr950705585a.5.1796905257207;
        Thu, 10 Dec 2026 04:20:57 -0800 (PST)
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr950701285a.5.1796905256681;
        Thu, 10 Dec 2026 04:20:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66676123sm1695640a12.35.2026.12.10.04.20.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:20:55 -0800 (PST)
Message-ID: <411644b6-e085-4daa-8b2b-e8c8bf40bcaf@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:20:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/14] thunderbolt: Make nhi->ops optional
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
 <20261205083342.4009278-11-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-11-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 9nNs7MPq4kHBO4LIbdV7M7Hr7stAPU4Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX6J0Oja8SE4tF
 LaHQI2smrJM1+A1Twg9pUXpv0b02sQ9t0sODc04YIobtsj1CyMYLWJhGThg7YwOETZOKRN0n4BM
 Tsd9VwZcgcnjGwxBkNILfZk+24yjke4I5ymJ0EDW3tR1vZzc1lvGjRlQh+C0nuBvM00k8ZoV440
 /uZYgpqgFwxlf1VcZ858nUb0TTBywZi6kS+8jlyO87kTcW2aPB1eZf7MiCLgH1TSNBAGgOhlMJ4
 mCXFpalyyRoz7UNLtZtGjyMlGfg2ZqFnLWyfrrKuEKFsAnxF5gzg66jT680IY2PzsVdnl14+Nw5
 M/KHpOHumKiKGJgynbp0NbV+0qUf3xh0SQ8PXsqL0jnCFFB+E9/mlrngmUfVJrv7BIJUplRE8qg
 NXYWrTayR5272QOQ5Au2SYJAewFOV0jrnipkInUGmj9b8/f6KDvHol7hVZtCOw9d2dW02kkVW+C
 BVzrO5Aokd1rqcwWXzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX1yv/jWOx1CxO
 D/XaRQ9QQ+Rfq3ny09KKzK+fCntJhfyCLb3Y8ms2QKmULVzU/8O6b5iYDeQwvmxts/BV4oBgNWK
 uiUlowgGpweUQ8Eaf+LZbLrc2Ymq2L8=
X-Proofpoint-GUID: 9nNs7MPq4kHBO4LIbdV7M7Hr7stAPU4Z
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a9929 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=I__mV1GmW9er5O8e6C8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_042059_131638_D6247802 
X-CRM114-Status: GOOD (  10.08  )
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
> Commit dd60fb487e55 ("thunderbolt: Require nhi->ops be valid")
> previously added a mandatory sanity-check in tb_nhi_probe() because
> ops->init_interrupts() was required for all drivers.
> 
> Now that non-MSI-X interrupt handling has been internalized into
> the NHI core, simple platform NHI drivers that use native software
> Connection Manager may not need to supply any custom callbacks,
> leaving nhi->ops as NULL. So make struct tb_nhi_ops optional again.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

