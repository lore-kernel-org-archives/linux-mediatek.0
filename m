Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132C4606A32D
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 11:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jsTBhJ+w;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TxYHDAdg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AbEogKzo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TGSXsDM/duWKHAz0pur1ybk39DmTxA/ktggrV1k74Hc=; b=jsTBhJ+wGSdJs2/m3cRxRsWu5/
	45Gw3p6aZ8DXwgYs6fYBuQTiKGYCOeqsJvVYrdnf5AJzhMmHr7BRZ1DQWgmJq6vdeiYJTHWe2rrE1
	6PJrxN0pin6ShHp5KMfNoHLfWPSIZkgEjy4BKTLDVg3PrT2JaYOIyyaskMBb4KAutzun7DR/Sts3k
	uXX7MhbUwXrFjO2FDsJnACxyNFLap2Srh4XahRypU4j7ShEAjlHdrsxBKdd39cMEv84f5x2M6zeVA
	9MLOJbx5HzQeh9FfjFYjCFomioSq+nBY14zIZh8Hozp+IPt6KLEhtAVL5z+eyOKxQa6cjsvioeMG5
	Sf7fGWeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbxl-0000000Ee2Z-3Ko7;
	Thu, 10 Dec 2026 11:05:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbxi-0000000Ee1i-3P43
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 11:05:24 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7DaMQ3135496
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 11:05:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TGSXsDM/duWKHAz0pur1ybk3
	9DmTxA/ktggrV1k74Hc=; b=TxYHDAdgZbU/Y0DXvQvj65LD+YKjNOtTuwBlZy9X
	QdSn9aSO/7DzQYYRtMfz7P1EspVXDrGtYkFSE+7tTQwrv9sIDFrBUPCJ+s5pGB5b
	yWz96yMMavkmaoxZi+qK+oTg48c5jkkR1J+8qC/+wIAiCHSuv6Df+llicxisrPaA
	m51HIvTN3KoLSKDYKEpFewpgt7Af4VUQnU+c/qRzPwNCPmVu9CJvQ0g2pUeRupD1
	Bz4bMRgZTqqGH0r48ZpIG43bB1rR1LUK4rElsu3Ls/CHmeNARaStQlNK2SSLcUGQ
	2GTo/Dx5nLPRDuOsJutHcjuxfthlB82mXFKF+qft6FfTzg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523u0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 11:05:21 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2cba05824so458592137.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 03:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900721; x=1797505521; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TGSXsDM/duWKHAz0pur1ybk39DmTxA/ktggrV1k74Hc=;
        b=AbEogKzoI2GIZ+xWMDJ/YxeW4P7rP7qIRAdgdqZy/92zsN6aTJvT1GHVz6o1uqdvMj
         Ylm+6fuEYSxYBXYxNQh7JD+4nu4a+zGzCFKglf1oVwCDu+z3pA77nOgOB7hWtOJHkIAc
         9rkKGMVkU0qov5Y7sN87aMM62pr0ofxG9a0Poo44j9doHXpwxxF6O3GZ30KYwNXfHJfv
         bQVmMVHrJHmQu2oG9CmVureLONFfti25hY8cdpw94XhkF/WtYhEYw49GIfg1UquFmzZ/
         j2POtF+mSAGYFCdOdqU+lGfTg/42Wu1kQren+w7s/6PnW342mO8sHVFGLXY/QHXn3kkZ
         nCIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900721; x=1797505521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGSXsDM/duWKHAz0pur1ybk39DmTxA/ktggrV1k74Hc=;
        b=gBTuhYiqiplTY5ua46WmoQq5pW9zJeGyujZsHAZEp5ZwbCAcullvdGlm3UImabTEHm
         vrQlttUklsr3jGHhBaPXcHV4xFEPDy5WhCjk+/5UbabGpMfAlZWU/EyQEbhuFoyDx0eF
         1imOv4aGZrY99iV806qj2zZZtS7CEEVBZGff/1zHE69ypVhP/wdcJFaOzmJ21JGuCX+U
         tcjm+qbv9nySUDlRf1CJsEnZ2p4goQd1/7FBDA5wT42nUx7bPkOKpsP/zSR7UBnEQ/Tk
         kocf7lK6prwi0vyGM9PKWPx4qEyu3RkXrvrJQ+Ic9Kq78bt6qpcaiYmIswm+YYA2f+KD
         SbzA==
X-Forwarded-Encrypted: i=1; AL+hErHQXYVc42T92jvYbn2WzUK1ALCYYS85v9VLAZ3uKML/18Gi6Rcsgr+NoOSy7qzOw00wff6qJ9C7jvT4BW3ZNA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEDUwCQrXdRYFueuI7YszJcBQgmLJ8IAbDZvGW92s/htnFA4/CX
	kRvMjCVEguJu7JWZTxnPYT3POtMYQ5pkmydi87GrN+r3AdaLdHjmfbhg/SH8+bLEHAcdYw14dPh
	a7pUeJ2xNdP5gWVV5Q2juLWjeQXxrio+PHwZzU3lcXYWBPFi94++jGeNrr4qI0gXlwfL3ZBZBbZ
	U=
X-Gm-Gg: AZFdTZe+lfitMIVETLoSNAgKeF1L0rIHi54NLIcpwROfuMXhqO/W2J6coe1X8S/KRPn
	dLj0D5nm1Pmt+64XK+LEB/IK2KOFQx52EeUKC8NbpEe0dzPcW4q1DDfdKmGYSQkDsdB4QdIzfjX
	UZOPGThzuV7AeZ/Dq1lyVsjXekYfYeuFTmbVHlm576YwYKWUgGSbKednGX3YFguvcUWmCi/XPOu
	Em3jvO4FpyuL2lTGigMT7ge02d1R+IL8qp4f4ttQ/k97gXBdlYXt8P7hZyI74ER+qSHG3vFd+hi
	GZ4AD2LeQcfTFlcb2Fqk6b9phvW+ZqQVz4Rb+AXpz7JXLzqyqu7/mue3oc5iVdYXmUFA1Ter38W
	8ICu2+uNvqO0ObTkVygKA7dB8DwUbyr/SooVYXuD/V9YVytXasxojJJ7DtPmwkA==
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr3615957137.35.1796900720832;
        Thu, 10 Dec 2026 03:05:20 -0800 (PST)
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr3615932137.35.1796900720286;
        Thu, 10 Dec 2026 03:05:20 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm12415954f8f.59.2026.12.10.03.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:05:19 -0800 (PST)
Date: Thu, 10 Dec 2026 13:05:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: abelvesa@kernel.org, sboyd@kernel.org, matthias.bgg@gmail.com,
        nfraprado@collabora.com, gregkh@linuxfoundation.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com
Subject: Re: [PATCH 2/3] spmi: mtk-pmif: Convert RCS interrupt to threaded
 nested handler
Message-ID: <5y244aaa46ecxrfy3r5y632fis4lmubq5irtazvtldhj4oziag@iofnmfqdtfid>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
 <20261210103440.11083-3-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210103440.11083-3-angelogioacchino.delregno@collabora.com>
X-Proofpoint-GUID: L7ShY0p9QgFTU9gs5UuNeCYWa_dgDY19
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXxuUuhJyxMKNr
 Kno60155+2LOYHT0lGy0ROLVWo3smAKTJB55AW1f2t86fDpr7WI470v5zQvS+aQGOKZBDCoJOCe
 CG/PvRjjB6xfOC31zy7T15Gbui+5eAyEYWTle/FYVs3PnV6oKly7xx3B2P2+ww2ixFkxzhdY/up
 a9nA2Z6hgLgrhehYZrzd5yzso26cd7Ey8TWvLTfTRcaOEfEj2uL1k6FTY7Il6QI9id/O8ClMOOL
 ufbGBa0oM2PU5t4B4FMYo5EoN2/v8mc0SyH+c00f5XE0e3Z46nCn/yQAV9NzYksmTGr2AL7et0o
 dyfoDRRiWUcNPj7S9+6JJxTboiW/WHKQffL3MZ0OQcTI0zdZGilUZ0jRn8dwrBFT2ekVZ/Pzgb7
 MCOz2hxybV5YPiWG5X4YUp06Gjpcb60zi7q3ufucnrgdxfwfWbekPx0mi6ydXX4+QOcSFxJ2kvw
 Tc+EysuVctODxggp/VQ==
X-Proofpoint-ORIG-GUID: L7ShY0p9QgFTU9gs5UuNeCYWa_dgDY19
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a8771 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=QX4gbG5DAAAA:8 a=EUspDBNiAAAA:8 a=g8VevvC8tv5ILSua1cEA:9 a=CjuIK1q_8ugA:10
 a=zZCYzV9kfG8A:10 a=-aSRE8QhW-JAV6biHavz:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX14W42YvdWUmh
 B/gVP/ZgL14F/Ez+OFn36ntBAh8RWWYTS/pXm0IRzLBaJyMyas+ZZ0FJDGe7/J4rxs12ajigufN
 dRciq65RVNozJurguIeQX77duWV2I3g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030522_967374_E4510B29 
X-CRM114-Status: GOOD (  11.95  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-10 11:34:39, AngeloGioacchino Del Regno wrote:
> The MediaTek SPMI 2.0 Controller's Request Capable Slave (RCS)
> IRQ serves to dispatch interrupt indications from devices under
> the bus, and those may need to use threaded handlers to avoid
> blocking for too much.
> 
> Convert the RCS interrupt dispatcher to request a threaded IRQ
> by itself both as an improvement to avoid blocking in the second
> level (where the first one is EINT or GIC, and the second one is
> this driver), and for other drivers for devices sitting under
> the SPMI bus to also be able to use threaded interrupts.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

