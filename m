Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12C0606A32E
	for <linux-mediatek@archiver.kernel.org>; Sun, 27 Dec 2026 04:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n7KmeZSe;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=bFlfHuVo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0cbBp+6LkebpHjj8FLg95NZ3XLl7+ak0Z9Yt5HgEMoU=; b=n7KmeZSeSjywAM
	Izt8O/AI03qU3SEDN4kk43xGblzQ+vqXGMcvj8fFIQFuGUXOxNBh4K5+2Xz7MAtBMhm11OM/klUXy
	wQEpfuKMXFc2fuaCjIfkH2YIIEUBQKyFblya4RgQkNV+yoaMieGhL9gQD+DgZGLSzJroj1Ll0jUdo
	oKQ2Y4aBQL8220EIq0oBKLrI7Jb3mt//rKA/L27TXNhUwn3VSnIQjFVpCvPRd3MTcygZV4FuC4rEi
	4/PlnsQorsVeXf6U+KPfLxGQks8g+4b0YYjRJA2omnE8R+xhSfZnP2qJlKDGd6/xaa7l/QD/HdOdi
	0inHT+G04P7jsIfPoqng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfyt-00000000SGl-1ja8;
	Sun, 27 Dec 2026 04:35:39 +0000
Received: from out203-205-221-202.mail.qq.com ([203.205.221.202])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfyp-00000000SFd-2tb0
	for linux-mediatek@lists.infradead.org;
	Sun, 27 Dec 2026 04:35:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798346132;
	bh=0cbBp+6LkebpHjj8FLg95NZ3XLl7+ak0Z9Yt5HgEMoU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bFlfHuVojf0u5wpVXQu7TNMZ+cDlkVs3mtV4pGXEbEJ0BvJ8zIKw2EjrCDry36dMC
	 eKNFLd+mb26C57mAN7Yxxto0StgpNydxmljv8WMHRyBf9VUvE8/70gBawJLu6IbpVZ
	 Ho6E+ISyMy6SXHPPrcP4JvWDM0u5/CSc8yQ2emMU=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 8DEBCC0C; Sun, 27 Dec 2026 12:35:30 +0800
X-QQ-mid: xmsmtpt1798346130tak4yiv9m
Message-ID: <tencent_8E9C9D57F37E2EC95900626D47F8C276B008@qq.com>
X-QQ-XMAILINFO: NxF5De9alh3H2A3dDQFqyNnJvNycVCUz4dGIHS9hTEF9MaLOLzdc3zNM50iAGk
	 Qo6Nq0SICNr6hkLnPgv9XPA03NvFuu223wecKA78dY79ouTEzFyZvJIhuaC/hdkmhQZj+Pa7k5nU
	 hC0iTPPgOXvyb99XnaSoTHfO1ymOyw2aJTqbEx0odhU47/edGoK8yYAT/Zq3SPL/3tvyXpdC4yLO
	 pzyqrJ5rLQyMYo8kwLkFMJMIW/7tqZL9cdTp80941iG6bZkZD2byRWmDCBsuYgNhuqMdJfJUqQUw
	 L4U9woWbsEuIBLsAqBw5vTDiWwLgk7REjo200m3xaK1onTYDx3xPan+V4GDEYXbmfR8QZIYfkiYw
	 115N/xE/9/w+Vzz0DDbMKw37e0VTN2CyoFmxbF4gPGdbLGyeyikl+kEKwxbhn6zgNopzsgEiGCX9
	 +9k+1JvPCTWrLFilf0y16KUfUwlD7QTwwe2M6O+Ee64C6Tn3g96ADHIJ71bOiEtAgELC2kjAk8eL
	 suoFzvuvxER6Bxdl45XPf5gvHyMy9gr/44ErcPGBomJ5tXUKbtruaMjpTdPyma8pd/7nDvlLhoaR
	 92/vTzQq1n4LpMBw5y+n8yO0ZQTMECcGUaU5Zqdr8Ha7iIdEfovKlHPof+M+Yilzkv4Ny7+8yS99
	 NfeSaJaUk0XK8dXoZwooKWW55DsDXlhTuZwln2R9M4DPL7z1yjjxWQcAS6mq0+DIZNWRoCxUd4QE
	 U9xYN2+BzpXROIJKsfb7+NmNCKzOLDRK1f+wJkc/F+PxfqOv/G7NNRHCLgJ0gu8SbSaOKfLRDNZB
	 aBQrhdeYUstDWzhZbZmr87tJAzkz7wk/dh1OFvkP6YaOGCJA9OGLYp4XYAGJy+ctXLXYOEyW0MuZ
	 l15XDV3fQgMYAl9lZyhsFcttx2HTKVbCorwj3enaK90Fw4DqemgGaWjuqJ/VZN+YavJA3Fcar/zt
	 rcnd6CGKQziP1jgShA6XojKD6JeYV2TBsG1LigA20fZHhmKgmjWPHa4CVa6zDMRwy7HetVzE+5G2
	 0XjmgQSfUCkJ3vCuglxMWHwDxpso/cTLcucjAp99P8YLVvDTAKTAJhcisR5V6PugqLPrW3XPL6c1
	 Z3rNametBE59VUXBSFl0UDK2YWnQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
Date: Sun, 27 Dec 2026 12:35:30 +0800
X-OQ-MSGID: <b5628b5c1681c1868aef26d3b3216dff@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
 Chen-Yu Tsai <wenst@chromium.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 Ulf Hansson <ulfh@kernel.org>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Heiko Stuebner <heiko@sntech.de>,
 linux-mediatek@lists.infradead.org,
 linux-pm@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: of: Use node parameter in of_get_regulator()
 fallback
In-Reply-To: <179833162495.962067.7538941819890139930.b4-review@b4>
References: <20261225-b4-regulator-of-get-node-v1-1-60bbd92f572d@vip.qq.com>
 <179833162495.962067.7538941819890139930.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_203536_040613_5ACBE78B 
X-CRM114-Status: GOOD (  12.15  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 12:33:44AM +0000, Mark Brown wrote:
> Sashiko reports I think accurately that there are some MediaTek boards
> relying on this bug so we need some fixes there to go along with this:

I get the same result from the DTBs and driver. Please leave v1
unapplied. I'll drop the stable Cc and won't request a backport until
the compatibility fixes are in place. I'd use stable+noautosel if
needed.

At f0457033b I checked 14 MediaTek SoC headers and 173 board/domain
pairs requiring a supply. Only MT8188_POWER_DOMAIN_CAM_VCORE (29) loses
a match, on these six boards grouped by shared include:

  mt8390-genio-common.dtsi
    mt8370-genio-510-evk, mt8390-genio-700-evk
  mt8390-grinn-genio-som.dtsi
    mt8370-grinn-genio-510-sbc, mt8390-grinn-genio-700-sbc
  mt8390-tungsten-smarc.dtsi
    mt8370-tungsten-smarc, mt8390-tungsten-smarc

The current fallback searches all of spm and picks up MFG0's
mt6359_vproc2_buck_reg in a different branch. With OF and REGULATOR
enabled, v1 searches only the CAM_VCORE subtree on fallback. If probe
reaches this domain, the optional get returns -ENODEV and scpsys_probe()
exits before registering the provider. The Geralt boards specify VPROC1
directly.

Chen-Yu Tsai flagged missing supplies on the MT8390 EVK in v9 3/3 on
2024-09-30 and mentioned getting the supply on first use:
https://lore.kernel.org/r/20240930044525.2043884-4-wenst@chromium.org

Angelo, Matthias, Ulf and Chen-Yu, could you help confirm which rail
actually feeds CAM_VCORE on each group, and how best to handle deployed
DTBs? Updating those DTSIs alone won't help older DTBs. I don't have
evidence to assume either VPROC1 or VPROC2.

KEEP_DEFAULT_OFF skips initial power-on but still requires the lookup at
probe. In mtk-pm-domains.c a NULL supply would let power-on proceed to
remove isolation. For a missing property, could we register the other
domains and fail requests for this subtree before touching hardware, or
acquire the supply on first use? We'd need to preserve explicit
supplies, real errors and -EPROBE_DEFER.

This was static analysis of nine external call sites and compiled DTBs,
with no MediaTek runtime testing. I built 836 board DTBs (122 MediaTek,
273 Rockchip, 430 Qualcomm, eight Renesas and three Freescale) and 14
MediaTek overlays separately. This doesn't cover arbitrary overlay
combinations.

Of four optional calls, I found no comparable new provider failure in
the i2c-core-of-prober, hd3ss3220 or qcom_pmic_typec_port cases checked.
The two bulk users, pci/pwrctrl/generic and pwrseq-pcie-m2, ultimately
use regulator_get() on the same device. Of three normal calls, AC200 and
AC300 have no matching PHY package in the in-tree DTs.

The third is Rockchip. Across 49 RK3588/RK3588S/RK3582 DTBs, 72 of 74
potential lookup changes lose a phandle. On demand, NORMAL_GET can then
use a dummy with full constraints if it is ready, or return
-EPROBE_DEFER while waiting for it.

Heiko and Sebastian, could you check actual power transitions,
especially on rk3588-evb1-v10 and rk3588s-evb1-v10? On both, VCODEC (13)
goes from the GPU (12) supply to vdd_vdenc_s0 on VCODEC's first child
RKVDEC0 (14). Each also has one NPU lookup in the 72 above.

Thanks,
Ruiqi


